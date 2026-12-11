## Present a native alert

Return an `AlertDialog<T>` directly from `showDialog<T>(builder: ...)`. UIKit
presents a `UIAlertController` using `.alert`. Android presents a
`MaterialAlertDialogBuilder` using the app's resolved native alert theme.
The platform lays out the alert, names and styles its actions, and handles
activation and dismissal. Supply an optional `title` and `content` as plain
`Text('…')`. The text supplies a native title or message string.

Copy the [complete alert example](https://github.com/binemmanuel/natively/blob/main/packages/natively/example/native_alert_dialog.dart)
into a generated app's `lib/main.dart`. In a vendored SDK, find the same file
at `packages/natively/example/native_alert_dialog.dart`.

## Handle results and cancellation

Each `AlertDialogAction<T>` declares a visible label with `child: Text('…')`
and can supply a typed `result`. The platform creates the accessible native
button with that label. Use a nonblank plain string. Rich text, custom styles,
text layout overrides and separate semantic labels are unsupported. The
definition is fixed while the alert is open.

Await `showDialog<T>` and handle the result after the alert has dismissed.
The action has no `onPressed` callback. For example, the runnable draft alert
returns a distinct enum value for **Keep editing**, **Remind me later** or
**Discard**. An action whose result is null and a native dismissal without
an action both produce null. Use a non-null value on the declared cancel
button to distinguish it from native dismissal.

On Android, `barrierDismissible: true` allows Back and outside touch to
close the alert without a result. UIKit stock alerts ignore outside taps.
Setting `barrierDismissible: false` keeps Android open on Back and outside
touch while letting declared actions and explicit `Navigator.pop` close it.
UIKit always owns stock alert placement and safe areas.

## Configure platform action roles

| Option | iOS | Android |
| --- | --- | --- |
| `style: .standard` | Regular native action | Assigned native button slot |
| `style: .cancel` | UIKit cancel action, at most one | Uses the negative slot when `androidButton` is omitted |
| `style: .destructive` | UIKit destructive treatment | Uses the assigned slot's native theme |
| `iosPreferred: true` | Marks one action as preferred | Has no effect |
| `androidButton` | Has no effect | Explicit positive, negative or neutral slot |
| `enabled: false` | Displays a disabled native action | Displays a disabled native button |

Material alerts have one positive, one neutral and one negative slot. The
framework reserves all explicit slots first, then assigns an implicit cancel
action to negative. Give conflicting cancel actions distinct explicit slots.
Remaining actions take the free slots in positive, neutral, negative order.
The source order determines which unassigned action gets the next free slot.
The native layout determines the buttons' on-screen order.

The example opens the same alert with its reminder enabled or disabled. Its
enabled reminder is preferred on iOS and neutral on Android. Its discard
action uses UIKit's destructive treatment and Android's positive slot.

## Open an alert without buttons

Omit `actions` or pass an empty list. Neither platform adds a close button.
Arrange a way to finish the operation, such as popping the same navigator when
your work completes. This is especially important on UIKit, where touching
outside a stock alert leaves it open. The example simulates work completing
after two seconds and closes the alert with `navigator.pop<bool>(true)`.

`AlertDialog.isSupported(context)` checks whether the selected navigator has
a stock alert host. Host capability 1 requires at least one action.
Capability 2 and later support alerts without buttons. Rebuild the paired native
host before using an empty action list. An older paired host reports an
unsupported request before presenting anything. This capability is a build
property and is independent of the device's OS version.

## Use the caller's theme

Stock alert capability 3 uses the caller's `ThemeData.colorScheme`. A theme
shared with the selected navigator updates the open alert when its palette
changes. A nearer local `Theme` is captured at opening and supplies that
presentation's palette. Capability 1 and 2 use the native theme.

On Android, `surfaceContainerHigh` colors the Material container, `onSurface`
colors the title and supplies the disabled action color, and
`onSurfaceVariant` colors the message. `primary` supplies the ordinary action
color and ripple, with an explicit `ThemeData.accentColor` taking precedence.
Material still supplies disabled and interaction opacity. A component style
with different native colors retains those colors. Removing the Dart
palette restores the current native colors on the open alert.

On iOS, UIKit uses the scheme's light or dark brightness. UIKit supplies its
own stock surface, title, message and action colors. An absent scheme lets
the alert follow the system appearance.

## Present retained content

A different builder root is retained content. For example, a text editor
returned directly from `showDialog` can keep its state as the popup resizes.
Android uses the native Material custom panel. The currently shipped iPhone
path uses a form that can attach to the bottom of the screen. Use the direct
`AlertDialog` root for a stock Apple alert. `useSafeArea` applies to retained
content. Keep sheet-specific navigation on the sheet API.
