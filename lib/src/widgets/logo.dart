import 'package:freshline/src/utils/theme.dart';
import 'package:natively/natively.dart';

class Logo extends StatelessWidget {
  const Logo({this.large = false});

  const Logo.large() : large = true;

  final bool large;

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);
    return Row(
      mainAxisSize: .min,

      children: [
        Image.asset(
          'assets/leaf.png',
          width: large ? 30 : 20,
          height: large ? 42 : 28,
          excludeFromSemantics: true,
        ),

        SizedBox(width: large ? 12 : 10),

        Text(
          'FreshLine',
          style: TextStyle(
            color: large ? FreshPalette.onBrand : palette.ink,
            fontSize: large ? 36 : 19,
            fontWeight: .w500,
          ),
        ),
      ],
    );
  }
}
