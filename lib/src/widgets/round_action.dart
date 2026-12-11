import 'dart:io';

import 'package:freshline/src/utils/icons.dart';
import 'package:freshline/src/utils/theme.dart';
import 'package:natively/natively.dart';

class RoundAction extends StatelessWidget {
  const RoundAction(
    this.glyph, {
    required this.label,
    required this.onPressed,
  }) : toolbar = false;

  const RoundAction.toolbar(
    this.glyph, {
    required this.label,
    required this.onPressed,
  }) : toolbar = true;

  final bool toolbar;

  final Glyph glyph;
  final String label;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);

    if (toolbar) {
      return IconButton.outlined(
        onPressed: onPressed,
        tooltip: label,

        ios: IOSBarItemStyle.standalone(
          foregroundColor: palette.ink,
        ),

        style: IconButton.styleFrom(
          side: BorderSide(color: palette.line),
          backgroundColor: palette.panel,
          foregroundColor: palette.ink,
          fixedSize: const Size(58, 58),
        ),
        icon: glyph.icon(size: Platform.isAndroid ? 25 : 20),
      );
    }

    return SizedBox.square(
      dimension: 48,

      child: IconButton(
        onPressed: onPressed,
        tooltip: label,

        ios: IOSButtonStyle(
          backgroundColor: palette.panel,
          foregroundColor: palette.ink,
          borderColor: palette.line,
          cornerStyle: .capsule,
          appearance: .filled,
          borderWidth: 1,
        ),

        style: IconButton.styleFrom(
          side: BorderSide(color: palette.line),
          backgroundColor: palette.panel,
          foregroundColor: palette.ink,
        ),

        icon: glyph.icon(size: 21, color: palette.ink),
      ),
    );
  }
}
