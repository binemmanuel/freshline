package com.natively.android

import android.os.Bundle
import android.app.Dialog
import android.content.DialogInterface
import android.content.res.ColorStateList
import android.content.res.Configuration
import android.graphics.Color
import android.text.format.DateFormat
import android.view.View
import android.view.ViewTreeObserver
import android.view.WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
import android.view.WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE
import android.widget.TextView
import androidx.fragment.app.DialogFragment
import androidx.fragment.app.Fragment
import androidx.fragment.app.FragmentManager
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.content.res.AppCompatResources
import androidx.core.graphics.ColorUtils
import com.google.android.material.R
import com.google.android.material.button.MaterialButton
import com.google.android.material.color.MaterialColors
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.google.android.material.datepicker.CalendarConstraints
import com.google.android.material.datepicker.CompositeDateValidator
import com.google.android.material.datepicker.DateValidatorPointBackward
import com.google.android.material.datepicker.DateValidatorPointForward
import com.google.android.material.datepicker.MaterialDatePicker
import com.google.android.material.timepicker.MaterialTimePicker
import com.google.android.material.timepicker.TimeFormat

/** Stock dialog attachment for one imperative overlay owned by page navigation. */
internal class NativelyPickerDialog(
    private val host: NativelyAndroidHost,
    private val manager: FragmentManager,
    private val transaction: NativelyNavigationTransaction,
    private val route: NativelyNavigationPresentation,
    private val shown: () -> Unit,
    private val terminal: (NativelyPickerDialog) -> Unit,
) {
    private val stockOptions = route.sheetOptions?.stockDialog
    private val stockAlert: AlertDialog? = stockOptions?.let(::createStockAlert)
    val presentationRoot get() = route.root
    private val stockTheme get() = (host.registry[route.root] as? NativelyViewGroup)?.stockAlertTheme

    private val picker: DialogFragment = route.sheetOptions?.datePicker?.let(::createDatePicker)
        ?: stockOptions?.let { options ->
            NativelyStockAlertFragment().apply {
                isCancelable = options.dismissible
                alert = stockAlert
                onShown = {
                    val native = requireNotNull(stockAlert)
                    for (action in options.actions) {
                        native.getButton(materialButton(action.slot))?.isEnabled = action.enabled
                    }
                    stockTheme?.let { applyStockAlertColors(native, native, options, it) }
                    published = true
                    shown()
                }
                onDismissed = ::dismissed
                onThemeChanged = ::refreshStockAlert
            }
        }
        ?: createTimePicker(requireNotNull(route.sheetOptions?.timePicker))

    private val stagingFlags = FLAG_NOT_FOCUSABLE or FLAG_NOT_TOUCHABLE
    private var originalFlags = 0
    private var originalAlpha = 1f
    private var originalDim = 0f
    private var observer: ViewTreeObserver? = null
    private var environment: NativelyEnvironmentSnapshot? = null
    private var generation = 0L
    private var ready = false
    private var published = false
    private var closed = false
    private var hiding = false
    private var selection: NativelyPickerValue? = null
    private lateinit var tag: String

    var isTerminalHidden = false
        private set
    val confirmedSelection get() = selection.takeIf { isTerminalHidden }
    val observedPresentation: NativelyNavigationPresentation?
        get() = route.takeIf { published && !isTerminalHidden && picker.dialog?.isShowing == true }

    private val beforeDraw = ViewTreeObserver.OnPreDrawListener {
        val view = picker.view
        // MDC can request another native layout during its first traversal.
        // Publish the first offer the existing content-ready check can accept.
        if (!closed && transaction.phase == 0 && view != null && !view.isLayoutRequested &&
            view.width > 0 && view.height > 0 && picker.isResumed && picker.dialog?.isShowing == true) {
            val current = host.sampleEnvironment(view)
            if (current != environment) {
                environment = current
                ready = false
                transaction.measured(route.presentation, ++generation)
                host.eventDispatcher?.invoke(transaction.identity.navigator, "navigation",
                    NativelyNavigationEvents.metrics(transaction.identity, route.presentation, generation, current))
                host.eventDispatcher?.invoke(0L, "__natively_runtime_frame__", null)
            }
        }
        true
    }

    private val lifecycle = object : FragmentManager.FragmentLifecycleCallbacks() {
        override fun onFragmentViewCreated(fm: FragmentManager, fragment: Fragment, view: View, state: Bundle?) {
            if (fragment !== picker || closed) return
            val window = requireNotNull(picker.requireDialog().window)
            originalFlags = window.attributes.flags
            originalAlpha = window.attributes.alpha
            originalDim = window.attributes.dimAmount
            window.addFlags(stagingFlags)
            window.attributes = window.attributes.apply {
                alpha = 0f
                dimAmount = 0f
            }
            observer = view.viewTreeObserver.also { it.addOnPreDrawListener(beforeDraw) }
        }

        override fun onFragmentViewDestroyed(fm: FragmentManager, fragment: Fragment) {
            if (fragment === picker) removeObserver()
        }
    }

    fun show(tag: String) {
        this.tag = tag
        if (stockAlert != null) return
        manager.registerFragmentLifecycleCallbacks(lifecycle, false)
        picker.show(manager, tag)
    }

    private fun createStockAlert(options: NativelyStockDialogOptions): AlertDialog {
        val builder = MaterialAlertDialogBuilder(requireNotNull(host.context))
        return configureStockAlert(builder, options) { action ->
            selected(NativelyStockDialogSelection(action))
        }.create().apply { setCanceledOnTouchOutside(options.dismissible) }
    }

    private fun configureStockAlert(
        builder: MaterialAlertDialogBuilder,
        options: NativelyStockDialogOptions,
        onAction: (Int) -> Unit,
    ): MaterialAlertDialogBuilder {
        builder
            .setTitle(options.title)
            .setMessage(options.message)
            .setCancelable(options.dismissible)
        for ((index, action) in options.actions.withIndex()) {
            val listener = DialogInterface.OnClickListener { _, _ ->
                if (action.enabled) onAction(index)
            }
            when (action.slot) {
                1 -> builder.setPositiveButton(action.label, listener)
                2 -> builder.setNegativeButton(action.label, listener)
                3 -> builder.setNeutralButton(action.label, listener)
            }
        }
        return builder
    }

    fun refreshStockAlert() {
        val configuration = picker.activity?.resources?.configuration ?: return
        refreshStockAlert(configuration)
    }

    private fun refreshStockAlert(configuration: Configuration) {
        val native = stockAlert?.takeIf { it.isShowing } ?: return
        val options = requireNotNull(stockOptions)
        val builder = configuredMaterialAlertBuilder(picker.activity, configuration) ?: return

        // Activity handles uiMode without recreation. Read the resolved native
        // styles from an unshown alert and keep the active controller and actions.
        val reference = configureStockAlert(builder, options) {}.create()
        reference.create()
        applyStockAlertColors(native, reference, options, stockTheme)
    }

    private fun createTimePicker(time: NativelyPickerTime): MaterialTimePicker =
        MaterialTimePicker.Builder()
            .setTheme(R.style.Theme_Material3_DayNight_Dialog)
            .setTimeFormat(if (DateFormat.is24HourFormat(host.context)) TimeFormat.CLOCK_24H else TimeFormat.CLOCK_12H)
            .setHour(time.hour)
            .setMinute(time.minute)
            .build().also { dialog ->
                dialog.addOnPositiveButtonClickListener { selected(NativelyPickerTime(dialog.hour, dialog.minute)) }
                dialog.addOnDismissListener { dismissed() }
            }

    private fun createDatePicker(date: NativelyDatePickerOptions): MaterialDatePicker<Long> {
        val millisecondsPerDay = 86_400_000L
        val first = date.first * millisecondsPerDay
        val last = date.last * millisecondsPerDay
        val bounds = CalendarConstraints.Builder().setStart(first).setEnd(last)
            .setOpenAt(date.open * millisecondsPerDay)
            .setValidator(CompositeDateValidator.allOf(listOf(
                DateValidatorPointForward.from(first), DateValidatorPointBackward.before(last),
            )))
            .build()
        return MaterialDatePicker.Builder.datePicker()
            .setSelection(date.initial?.times(millisecondsPerDay))
            .setCalendarConstraints(bounds)
            .build().also { dialog ->
                dialog.addOnPositiveButtonClickListener { utc ->
                    if (utc != null && utc in first..last && utc % millisecondsPerDay == 0L) {
                        selected(NativelyPickerDate((utc / millisecondsPerDay).toInt()))
                    }
                }
                dialog.addOnDismissListener { dismissed() }
            }
    }

    private fun selected(value: NativelyPickerValue) {
        if (published && !closed && !hiding && !isTerminalHidden) selection = value
    }

    private fun dismissed() {
        if (closed || isTerminalHidden) return
        isTerminalHidden = true
        terminal(this)
    }

    fun acceptsContentReady(id: NativelyNavigationIdentity, expected: Long): Boolean =
        !closed && !isTerminalHidden && !published && id == transaction.identity &&
            transaction.phase == 0 && generation > 0 && expected == generation &&
            picker.view?.let { !it.isLayoutRequested && host.sampleEnvironment(it) == environment } == true

    fun contentReady(id: NativelyNavigationIdentity, expected: Long): Boolean {
        if (!acceptsContentReady(id, expected) || host.registry[route.root]?.parent != null ||
            !host.registry.containsKey(route.root)) return false
        ready = transaction.contentReady(id, route.presentation, expected)
        return ready
    }

    fun acceptsBegin(id: NativelyNavigationIdentity, contentReadyInBatch: Boolean = false): Boolean =
        if (stockAlert != null) {
            !closed && !published && !picker.isAdded && !manager.isStateSaved &&
                id == transaction.identity && transaction.phase == 0
        } else {
            (ready || contentReadyInBatch) && acceptsContentReady(id, generation) &&
                picker.isResumed && picker.dialog?.isShowing == true
        }

    fun publish(id: NativelyNavigationIdentity): ByteArray {
        check(acceptsBegin(id))
        if (stockAlert != null) {
            val began = requireNotNull(transaction.begin(id))
            picker.show(manager, tag)
            return began
        }
        transaction.contentLaidOut(route.presentation, generation)
        val began = requireNotNull(transaction.begin(id))
        removeObserver()

        val window = requireNotNull(picker.requireDialog().window)
        window.attributes = window.attributes.apply {
            alpha = originalAlpha
            dimAmount = originalDim
        }
        window.setFlags(originalFlags, stagingFlags)
        published = true
        return began
    }

    fun requestHidden() {
        if (closed || hiding || isTerminalHidden) return
        hiding = true
        picker.dismiss()
    }

    fun closeSession(dismissNative: Boolean = true) {
        if (!closed) {
            closed = true
            removeObserver()
            manager.unregisterFragmentLifecycleCallbacks(lifecycle)
            when (picker) {
                is MaterialTimePicker -> {
                    picker.clearOnPositiveButtonClickListeners()
                    picker.clearOnDismissListeners()
                }
                is MaterialDatePicker<*> -> {
                    picker.clearOnPositiveButtonClickListeners()
                    picker.clearOnDismissListeners()
                }
                is NativelyStockAlertFragment -> {
                    picker.onShown = null
                    picker.onDismissed = null
                    picker.onThemeChanged = null
                }
            }
        }
        if (dismissNative && picker.isAdded && !isTerminalHidden) picker.dismissNow()
    }

    private fun removeObserver() {
        observer?.takeIf { it.isAlive }?.removeOnPreDrawListener(beforeDraw)
        observer = null
    }
}

private fun materialButton(slot: Int): Int = when (slot) {
    1 -> DialogInterface.BUTTON_POSITIVE
    2 -> DialogInterface.BUTTON_NEGATIVE
    3 -> DialogInterface.BUTTON_NEUTRAL
    else -> error("Invalid Material alert button slot")
}

/** Maps Dart roles into the stock MDC color slots and preserves component overrides. */
internal fun applyStockAlertColors(
    dialog: AlertDialog,
    reference: AlertDialog,
    options: NativelyStockDialogOptions,
    palette: NativelyThemePalette?,
) {
    materialAlertSurface(reference)?.let { shape ->
        val defaults = shape.fillColor
        val normalFill = MaterialColors.getColor(reference.context, R.attr.colorSurfaceContainerHigh, Color.TRANSPARENT)
        val fill = palette?.roles?.get("surfaceContainerHigh")
        materialAlertSurface(dialog)?.fillColor = if (fill != null && defaults?.matchesSolid(normalFill) == true) {
            ColorStateList.valueOf(fill)
        } else {
            defaults
        }
    }

    applyAlertLabel(dialog, reference, androidx.appcompat.R.id.alertTitle,
        R.attr.colorOnSurface, palette?.roles?.get("onSurface"))
    applyAlertLabel(dialog, reference, android.R.id.message,
        R.attr.colorOnSurfaceVariant, palette?.roles?.get("onSurfaceVariant"))

    for (action in options.actions) {
        val slot = materialButton(action.slot)
        val source = reference.getButton(slot) ?: continue
        val target = dialog.getButton(slot) ?: continue
        if (source is MaterialButton && target is MaterialButton) {
            applyAlertActionColors(target, source, palette)
        } else {
            target.setTextColor(source.textColors)
        }
    }
}

private fun ColorStateList.matchesSolid(color: Int): Boolean = !isStateful && defaultColor == color

private fun applyAlertLabel(dialog: AlertDialog, reference: AlertDialog, id: Int, attr: Int, color: Int?) {
    val source = reference.findViewById<TextView>(id) ?: return
    val colors = source.textColors
    val role = MaterialColors.getColor(source.context, attr, Color.TRANSPARENT)
    val paint = if (color != null && colors.matchesSolid(role)) ColorStateList.valueOf(color) else colors
    dialog.findViewById<TextView>(id)?.setTextColor(paint)
}

private val alertDisabled = intArrayOf(-android.R.attr.state_enabled)
private val alertEnabled = intArrayOf(android.R.attr.state_enabled)
private val alertInteractionStates = arrayOf(
    intArrayOf(android.R.attr.state_enabled, android.R.attr.state_pressed),
    intArrayOf(android.R.attr.state_enabled, android.R.attr.state_focused),
    intArrayOf(android.R.attr.state_enabled, android.R.attr.state_hovered),
    intArrayOf(),
)

private fun applyAlertActionColors(button: MaterialButton, reference: MaterialButton, palette: NativelyThemePalette?) {
    val primary = palette?.accent ?: palette?.roles?.get("primary")
    val onSurface = palette?.roles?.get("onSurface")
    val text = reference.textColors
    val ripple = reference.rippleColor
    if (primary == null && onSurface == null) {
        button.setTextColor(text)
        button.rippleColor = ripple
        return
    }

    val defaultText = AppCompatResources.getColorStateList(reference.context, R.color.m3_text_button_foreground_color_selector)
    val textStates = listOf(alertDisabled, alertEnabled) + alertInteractionStates
    button.setTextColor(if (text.matches(defaultText, textStates)) {
        val disabled = text.colorAt(alertDisabled)
        ColorStateList(arrayOf(alertDisabled, intArrayOf()), intArrayOf(
            onSurface?.let { inheritAlertAlpha(it, disabled) } ?: disabled,
            primary ?: text.colorAt(alertEnabled),
        ))
    } else {
        text
    })

    val defaultRipple = AppCompatResources.getColorStateList(reference.context, R.color.m3_text_button_ripple_color_selector)
    button.rippleColor = if (primary != null && ripple?.matches(defaultRipple, alertInteractionStates.asList()) == true) {
        ColorStateList(alertInteractionStates, alertInteractionStates.map { inheritAlertAlpha(primary, ripple.colorAt(it)) }.toIntArray())
    } else {
        ripple
    }
}

private fun ColorStateList.matches(reference: ColorStateList, states: List<IntArray>): Boolean =
    isStateful == reference.isStateful && states.all { colorAt(it) == reference.colorAt(it) }

private fun ColorStateList.colorAt(state: IntArray): Int = getColorForState(state, defaultColor)

private fun inheritAlertAlpha(color: Int, native: Int): Int =
    ColorUtils.setAlphaComponent(color, (Color.alpha(color) * Color.alpha(native) + 127) / 255)

/** The fragment owns the native window through show, dismissal and restoration. */
internal class NativelyStockAlertFragment : DialogFragment() {
    var alert: AlertDialog? = null
    var onShown: (() -> Unit)? = null
    var onDismissed: (() -> Unit)? = null
    var onThemeChanged: ((Configuration) -> Unit)? = null
    private var nightMode = Configuration.UI_MODE_NIGHT_UNDEFINED

    override fun onCreateDialog(savedInstanceState: Bundle?): Dialog =
        alert ?: super.onCreateDialog(savedInstanceState)

    override fun onStart() {
        super.onStart()
        nightMode = resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK
        alert?.takeIf { it.isShowing }?.let { onShown?.invoke() }
    }

    override fun onConfigurationChanged(newConfig: Configuration) {
        super.onConfigurationChanged(newConfig)
        val mode = newConfig.uiMode and Configuration.UI_MODE_NIGHT_MASK
        if (nightMode == mode) return
        nightMode = mode
        onThemeChanged?.invoke(newConfig)
    }

    override fun onDismiss(dialog: DialogInterface) {
        super.onDismiss(dialog)
        onDismissed?.invoke()
    }
}
