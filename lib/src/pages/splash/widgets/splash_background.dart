import 'package:freshline/src/utils/theme.dart';
import 'package:natively/natively.dart';

class const SplashBackground({
  super.key,
  final Widget? child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: .expand,

      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/market-splash.jpg',
            excludeFromSemantics: true,
            fit: .cover,
          ),
        ),

        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: FreshPalette.photoTint,
                end: .bottomCenter,
                begin: .topCenter,
              ),
            ),
          ),
        ),

        ?child,

        const SafeArea(
          right: false,
          left: false,
          top: false,

          child: Align(
            alignment: .bottomCenter,

            child: Padding(
              padding: .only(bottom: 16),

              child: const Text(
                'Farm produce, moving on time.',
                style: TextStyle(
                  color: FreshPalette.onBrand,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
