import 'package:freshline/src/utils/icons.dart';
import 'package:freshline/src/utils/theme.dart';
import 'package:natively/natively.dart';

class ActionPill extends StatelessWidget {
  const ActionPill(
    this.label, {
    required this.onPressed,
    this.fill,
    this.color,
    this.outline,
    this.glyph,
    this.leading = false,
    this.height = 52,
    this.fontSize = 16,
    this.stretch = true,
  });

  final String label;
  final void Function()? onPressed;
  final Color? fill;
  final Color? color;
  final Color? outline;
  final Glyph? glyph;
  final bool leading;
  final double height;
  final double fontSize;
  final bool stretch;

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);
    final inverse = palette.brightness == .dark && fill == null;
    final background = fill ?? (inverse ? palette.teal : FreshPalette.forest);
    final foreground =
        color ?? (inverse ? FreshPalette.forest : FreshPalette.onBrand);

    return SizedBox(
      height: height * MediaQuery.textScaleFactorOf(context).clamp(1.0, 1.5),
      width: stretch ? .infinity : null,

      child: FilledButton.icon(
        onPressed: onPressed,
        iconAlignment: leading ? .start : .end,
        ios: IOSButtonStyle(
          backgroundStateColors: .new(disabled: palette.frost),
          foregroundStateColors: .new(disabled: palette.muted),
          contentInsets: const .symmetric(horizontal: 14),
          borderWidth: outline == null ? null : 1,
          backgroundColor: background,
          foregroundColor: foreground,
          cornerStyle: .capsule,
          appearance: .filled,
          borderColor: outline,
        ),

        style: FilledButton.styleFrom(
          side: outline == null ? null : .new(color: outline!),
          padding: const .symmetric(horizontal: 14),

          disabledBackgroundColor: palette.frost,
          disabledForegroundColor: palette.muted,
          backgroundColor: background,
          foregroundColor: foreground,

          textStyle: .new(
            fontSize: fontSize,
            color: foreground,
            fontWeight: .w500,
          ),
        ),

        icon: glyph?.icon(size: fontSize, color: foreground),

        label: Text(label),
      ),
    );
  }
}
