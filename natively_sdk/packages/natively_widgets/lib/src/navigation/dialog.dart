part of 'navigator.dart';

/// The role of an [AlertDialogAction]. UIKit uses it to choose native styling.
enum AlertDialogActionStyle {
  /// A regular action with the platform's default button treatment.
  standard,

  /// A UIKit cancel action. A Material action with no explicit slot uses
  /// [AndroidAlertDialogButton.negative].
  cancel,

  /// A UIKit destructive action. Material keeps its theme's button styling
  /// for the assigned slot.
  destructive,
}

/// The native Material button slot. UIKit uses the declared actions and roles.
enum AndroidAlertDialogButton {
  /// The primary action, such as Save or Confirm.
  positive,

  /// The opposing action, such as Cancel or Keep editing.
  negative,

  /// An alternative action, such as Remind me later.
  neutral,
}

/// A native button that closes an [AlertDialog] and supplies a typed result.
///
/// The platform lays out, presents and dismisses the button and alert. An
/// action declares a [result] instead of an `onPressed` callback. Await
/// [showDialog] to act on that result after dismissal.
///
/// See the [native dialog guide](https://github.com/binemmanuel/natively/blob/main/packages/natively/doc/native_dialogs.md)
/// for a complete example.
final class AlertDialogAction<T extends Object?> {
  /// Creates a native action with a plain text label and optional result.
  const AlertDialogAction({
    required this.child,
    this.result,
    this.style = AlertDialogActionStyle.standard,
    this.enabled = true,
    this.iosPreferred = false,
    this.androidButton,
  });

  /// The label supplied to the native button, including its accessible name.
  ///
  /// Use an unstyled, nonblank `Text('Label')`. The text becomes the native
  /// string and does not mount a retained child. Rich text, styling, separate
  /// semantic labels and text layout overrides are unsupported.
  final Text child;

  /// The value returned by [showDialog] when the user activates this action.
  ///
  /// Use a value compatible with the dialog future's type. An omitted or null
  /// value yields null, just like a system dismissal. Give a declared cancel
  /// action a distinct value if your app needs to tell those outcomes apart.
  final T? result;

  /// The UIKit action role and Material's implicit cancel-slot hint.
  ///
  /// Defaults to [AlertDialogActionStyle.standard]. UIKit accepts one cancel
  /// action. Material uses its theme for all roles.
  final AlertDialogActionStyle style;

  /// Whether the native button can be activated. Defaults to true.
  final bool enabled;

  /// Emphasizes this action as UIKit's suggested choice.
  ///
  /// UIKit highlights its label instead of the Cancel action's label.
  /// Pressing Return on a connected hardware keyboard activates it.
  ///
  /// Does not change the action's position, role or result.
  /// Only one action may be preferred. Defaults to false.
  /// Has no effect on Android.
  final bool iosPreferred;

  /// The explicit Material button slot. UIKit ignores this option.
  ///
  /// Material reserves explicit slots first, then puts any unassigned
  /// [AlertDialogActionStyle.cancel] action in the negative slot. A conflict
  /// requires distinct explicit slots. The remaining actions use the free
  /// slots in positive, neutral, negative order, in declaration order.
  final AndroidAlertDialogButton? androidButton;
}

/// A native UIKit or Material alert declaration for the root of [showDialog].
///
/// Return this widget directly from [showDialog]'s builder. iOS presents a
/// `UIAlertController` with the `alert` style. Android presents a Material
/// alert using the application's resolved native alert theme.
///
/// The declaration is read when the alert opens. UIKit or Material owns text
/// styling, button layout, focus and dismissal. With a current host, the
/// caller's [ThemeData.colorScheme] supplies Android's Material color roles.
/// UIKit uses the scheme's brightness with its native alert colors. See the
/// [native dialog guide](https://github.com/binemmanuel/natively/blob/main/packages/natively/doc/native_dialogs.md)
/// for results, platform options and examples.
final class AlertDialog<T extends Object?> extends StatelessWidget {
  /// Creates an alert with an optional title, message and list of actions.
  const AlertDialog({this.title, this.content, this.actions = const []});

  /// The optional native title as unstyled plain [Text].
  final Text? title;

  /// The optional native message as unstyled plain [Text].
  ///
  /// This slot supplies a string. An editor or other retained widget tree
  /// belongs in the retained content form of [showDialog].
  final Text? content;

  /// The native buttons and values they return when activated.
  ///
  /// Android accepts up to three distinct slots. UIKit accepts at most one
  /// cancel and one preferred action. Omitting this list creates no buttons
  /// on a host with stock dialog capability 2 or later. Use [Navigator.pop] to
  /// explicitly close an alert without buttons.
  final List<AlertDialogAction<T>> actions;

  /// Whether the chosen [Navigator] has a paired stock alert host.
  ///
  /// Capability 1 requires at least one declared action. Capability 2
  /// supports an empty [actions] list. Capability 3 also applies the caller's
  /// theme. This method returns true for all three.
  static bool isSupported(
    BuildContext context, {
    bool useRootNavigator = true,
  }) {
    final navigator = Navigator.maybeOf(
      context,
      rootNavigator: useRootNavigator,
    );
    return _stockDialogPlatform(navigator) != null;
  }

  @override
  Widget build(BuildContext context) => throw StateError(
    'AlertDialog must be returned directly by showDialog(builder:).',
  );
}

int? _stockDialogPlatform(NavigatorState? navigator) {
  final root = navigator?._nativeRoot;
  final version = root?.stockDialogVersion;
  if (version != 1 && version != 2 && version != 3) return null;
  return switch (root?.measurementContext?.platform) {
    1 => 1,
    2 => 2,
    _ => null,
  };
}

/// Whether the selected Navigator has a host for retained content dialogs.
bool isDialogSupported(BuildContext context, {bool useRootNavigator = true}) {
  final navigator = Navigator.maybeOf(context, rootNavigator: useRootNavigator);
  return _dialogPlatform(navigator) != null;
}

int? _dialogPlatform(NavigatorState? navigator) {
  final root = navigator?._nativeRoot;
  final metrics = root?.measurementContext;
  if (root == null || metrics == null) return null;
  return switch (metrics.platform) {
    1 when metrics.platformSheetOptionsVersion >= 1 => 1,
    2 when root.floatingDialogVersion == 1 => 2,
    _ => null,
  };
}

/// Presents an alert declaration or retained content in a native modal.
///
/// Return an [AlertDialog] directly from `builder` for a stock UIKit or
/// Material alert. Await the result of type `T?` after dismissal. A declared
/// action supplies its [AlertDialogAction.result]. Explicit [Navigator.pop]
/// can supply a result in either presentation. Other dismissal returns null.
///
/// A composed body uses retained content. Initial builder execution inherits
/// the presenter's geometry. Retained children then lay out in the measured
/// popup and keep their context as its bounds change. The current retained
/// presentation on iPhone can appear as a bottom-attached form.
///
/// `barrierDismissible` controls outside touch and Back on Android and native
/// dismissal of the UIKit retained form. UIKit stock alerts ignore outside
/// taps. `useSafeArea` applies only to retained content. The navigator is
/// selected from `context`, with the root used unless `useRootNavigator` is
/// false. `routeSettings` supplies the route's settings.
///
/// See the [native dialog guide](https://github.com/binemmanuel/natively/blob/main/packages/natively/doc/native_dialogs.md)
/// for platform behavior and a runnable example.
Future<T?> showDialog<T>({
  required BuildContext context,
  required Widget Function(BuildContext context) builder,
  bool barrierDismissible = true,
  bool useSafeArea = true,
  bool useRootNavigator = true,
  RouteSettings? routeSettings,
}) {
  final navigator = Navigator.of(context, rootNavigator: useRootNavigator);
  final retainedPlatform = _dialogPlatform(navigator);
  final stockPlatform = _stockDialogPlatform(navigator);
  if (retainedPlatform == null && stockPlatform == null) {
    throw UnsupportedError('showDialog requires a paired native dialog host.');
  }

  final callerTheme = context.getInheritedWidgetOfExactType<Theme>();
  final navigatorTheme = navigator.context
      .getInheritedWidgetOfExactType<Theme>();
  final theme = identical(callerTheme, navigatorTheme)
      ? null
      : callerTheme?.data;
  final callerDirection = context
      .getInheritedWidgetOfExactType<Directionality>()
      ?.textDirection;
  final route = _DialogRouteSpec<T>(
    retained: switch (retainedPlatform) {
      1 => NavigationPresentation.sheet(
        ios: IOSSheetOptions(
          detents: navigator._hasPlatformSheetOptions(1, version: 2)
              ? const [IOSSheetDetent.content]
              : const [IOSSheetDetent.large],
          prefersPageSizing: false,
          dismissible: barrierDismissible,
        ),
      ),
      2 => nativeAndroidFloatingDialogPresentation(
        dismissible: barrierDismissible,
      ),
      _ => null,
    },
    stockPlatform: stockPlatform,
    stockVersion: navigator._nativeRoot?.stockDialogVersion ?? 0,
    dismissible: barrierDismissible,
  );

  return navigator._pushRoute(
    _DialogRoute<T>(
      route,
      settings: routeSettings,
      builder: (_) => _NativeDialogContent(
        builder,
        route,
        theme,
        callerDirection,
        useSafeArea,
      ),
    ),
    coalesce: false,
  );
}

final class _DialogRoute<T> extends NativePageRoute<T> {
  _DialogRoute(this._dialogSpec, {required super.builder, super.settings});

  final _DialogRouteSpec<T> _dialogSpec;

  @override
  NavigationRouteSpec<T> get _spec => _dialogSpec;
}

final class _DialogRouteSpec<T> extends NavigationRouteSpec<T> {
  _DialogRouteSpec({
    required this.retained,
    required this.stockPlatform,
    required this.stockVersion,
    required this.dismissible,
  }) : super(
         // The object must have a different identity for each invocation.
         // ignore: prefer_const_constructors
         key: ValueKey(Object()),
         compatibility: _DialogRoute<T>,
         presentation: const NavigationPresentation.sheet(),
       );

  final NavigationPresentation? retained;
  final int? stockPlatform;
  final int stockVersion;
  final bool dismissible;
  NavigationPresentation? _selected;
  Object? _error;
  List<T?> _results = [];

  @override
  NavigationPresentation get presentation =>
      _selected ?? const NavigationPresentation.sheet();

  @override
  bool get selectsPresentationFromRoot => true;

  @override
  Object? get presentationSelectionError => _error;

  @override
  T? stockDialogResult(int action) => _results[action];

  bool get selected => _selected != null || _error != null;

  void select(Widget Function() build) {
    try {
      final candidate = build();
      if (candidate is AlertDialog<Object?>) {
        final platform = stockPlatform;
        if (platform == null) {
          throw UnsupportedError(
            'This Navigator requires a paired stock alert host. '
            'Check AlertDialog.isSupported(context) before presenting.',
          );
        }
        final actions = candidate.actions;
        if (actions.isEmpty && stockVersion < 2) {
          throw UnsupportedError(
            'This paired stock alert host requires an action. '
            'Rebuild the native host for alerts without actions.',
          );
        }
        final native = _stockActions(actions, platform);
        final title = _stockText(candidate.title);
        final message = _stockText(candidate.content);
        var bytes = 7;
        for (final text in [title, message]) {
          if (text != null) bytes += 2 + utf8.encode(text).length;
        }
        for (final action in native) {
          bytes += 5 + utf8.encode(action.label).length;
        }
        if (bytes > 16384) {
          throw ArgumentError(
            'Stock alert text exceeds the host protocol limit.',
          );
        }
        _results = List.unmodifiable(
          actions.map((action) {
            if (!accepts(action.result)) {
              throw ArgumentError(
                'Alert action result must match showDialog<$T>.',
              );
            }
            return action.result as T?;
          }),
        );
        _selected = nativeStockDialogPresentation(
          NativeStockDialog(
            title: title,
            message: message,
            dismissible: dismissible,
            actions: native,
          ),
        );
      } else {
        _selected =
            retained ??
            (throw UnsupportedError(
              'This Navigator has no retained dialog host.',
            ));
      }
    } catch (error) {
      _error = error;
    }
  }
}

String? _stockText(Text? label) {
  if (label == null) return null;
  if (label.runtimeType != Text ||
      label.data == null ||
      label.style != null ||
      label.textAlign != null ||
      label.textDirection != null ||
      label.semanticsLabel != null ||
      label.maxLines != null ||
      label.softWrap != null ||
      label.overflow != null ||
      label.textScaler != null ||
      // ignore: deprecated_member_use_from_same_package
      label.textScaleFactor != null) {
    throw ArgumentError('Stock alert slots require unstyled plain Text.');
  }
  return label.data;
}

List<NativeStockDialogAction> _stockActions(
  List<AlertDialogAction<Object?>> actions,
  int platform,
) {
  final material = platform == 2;
  final slots = List<AndroidAlertDialogButton?>.filled(actions.length, null);
  if (material) {
    _assignMaterialSlots(actions, slots);
  } else if (actions.where((action) => action.iosPreferred).length > 1 ||
      actions
              .where((action) => action.style == AlertDialogActionStyle.cancel)
              .length >
          1) {
    throw ArgumentError(
      'UIKit admits one Cancel and one preferred alert action.',
    );
  }

  return [
    for (var index = 0; index < actions.length; index++)
      _nativeStockAction(actions[index], slots[index], material),
  ];
}

NativeStockDialogAction _nativeStockAction(
  AlertDialogAction<Object?> action,
  AndroidAlertDialogButton? slot,
  bool material,
) {
  final label = _stockText(action.child)!;
  if (label.trim().isEmpty) {
    throw ArgumentError('Alert action labels cannot be empty.');
  }
  return (
    label: label,
    style: action.style.index,
    enabled: action.enabled,
    preferred: !material && action.iosPreferred,
    androidButton: slot == null ? 0 : slot.index + 1,
  );
}

void _assignMaterialSlots(
  List<AlertDialogAction<Object?>> actions,
  List<AndroidAlertDialogButton?> slots,
) {
  final available = {
    AndroidAlertDialogButton.positive,
    AndroidAlertDialogButton.neutral,
    AndroidAlertDialogButton.negative,
  };
  if (actions.length > available.length) {
    throw ArgumentError('Material alerts admit three native button slots.');
  }
  for (var index = 0; index < actions.length; index++) {
    if (actions[index].androidButton case final slot?) {
      if (!available.remove(slot)) {
        throw ArgumentError('Duplicate Material alert button slot.');
      }
      slots[index] = slot;
    }
  }
  for (var index = 0; index < actions.length; index++) {
    if (slots[index] == null &&
        actions[index].style == AlertDialogActionStyle.cancel) {
      const cancel = AndroidAlertDialogButton.negative;
      if (!available.remove(cancel)) {
        throw ArgumentError(
          'Declare distinct slots for Material cancel actions.',
        );
      }
      slots[index] = cancel;
    }
  }
  for (var index = 0; index < slots.length; index++) {
    if (slots[index] == null) {
      final slot = available.first;
      available.remove(slot);
      slots[index] = slot;
    }
  }
}

class _NativeDialogContent extends StatelessWidget {
  const _NativeDialogContent(
    this.builder,
    this.route,
    this.theme,
    this.direction,
    this.useSafeArea,
  );

  final Widget Function(BuildContext) builder;
  final _DialogRouteSpec<Object?> route;
  final ThemeData? theme;
  final TextDirection? direction;
  final bool useSafeArea;

  @override
  Widget build(BuildContext context) {
    final measured =
        context
            .dependOnInheritedWidgetOfExactType<NavigationActivity>()
            ?.hasMeasuredViewport ==
        true;
    Widget content = _DialogBuilder(builder, route, measured);
    if (useSafeArea) {
      content = SafeArea(
        left: measured,
        top: measured,
        right: measured,
        bottom: measured,

        child: content,
      );
    }
    if (theme case final data?) content = Theme(data: data, child: content);
    if (direction case final textDirection?) {
      content = Directionality(textDirection: textDirection, child: content);
    }
    return content;
  }
}

class _DialogBuilder extends StatelessWidget {
  const _DialogBuilder(this.builder, this.route, this.measured);

  final Widget Function(BuildContext) builder;
  final _DialogRouteSpec<Object?> route;
  final bool measured;

  @override
  Widget build(BuildContext context) {
    if (!route.selected) route.select(() => builder(context));
    if (route.presentation.stockDialog != null) {
      if (route.stockVersion >= 3) {
        final element = context as Element;
        reportStockAlertTheme(element, (root) {
          return nativeThemeProperties(
            context,
            root.measurementContext,
          )['nativeTheme'];
        });
      }
      return const SizedBox.shrink();
    }
    if (route.presentationSelectionError != null || !measured) {
      return const SizedBox.shrink();
    }

    final content = builder(context);
    if (content is AlertDialog<Object?>) {
      throw StateError(
        'showDialog cannot switch from retained content to a stock alert.',
      );
    }
    return content;
  }
}
