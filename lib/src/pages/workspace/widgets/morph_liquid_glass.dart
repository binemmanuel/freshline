import 'package:natively/natively.dart';

class MorphLiquidGlass extends StatefulWidget {
  const new({super.key});

  @override
  State<MorphLiquidGlass> createState() => _MorphLiquidGlassState();
}

class _MorphLiquidGlassState extends State<MorphLiquidGlass> {
  bool _isExpanded = false;

  double get _diameter => 80.0;
  double get _gap => 10.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 40,
      children: [
        SizedBox(
          width: 2 * _diameter + _gap,
          height: _diameter,

          child: Center(
            child: GlassGroup(
              spacing: _gap,
              transition: .morph,

              child: Row(
                mainAxisSize: .min,
                spacing: _gap,

                children: [
                  GlassContainer.symbol(
                    dimension: _diameter,
                    isInteractive: true,

                    icon: const Icon.adaptive(
                      sfSymbol: SFSymbols.scribbleVariable,
                      material: Icons.draw_outlined,
                      size: 30,
                    ),
                  ),

                  if (_isExpanded)
                    GlassContainer.symbol(
                      dimension: _diameter,
                      isInteractive: true,

                      icon: const Icon.adaptive(
                        material: Icons.auto_fix_normal,
                        sfSymbol: SFSymbols.eraserFill,
                        size: 30,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),

        FilledButton.tonal(
          ios: const IOSButtonStyle(appearance: .glass, controlSize: .large),
          onPressed: () => setState(() => _isExpanded = !_isExpanded),
          child: const Text('Toggle'),
        ),
      ],
    );
  }
}

class GlassSymbol extends StatelessWidget {
  const new({
    super.key,
    required this.dimension,
    required this.sfSymbol,
    required this.material,
  });

  final double dimension;
  final SFSymbol sfSymbol;
  final IconData material;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: dimension,

      child: GlassContainer(
        foregroundTransition: .blurAndFocus,
        shape: const .capsule(),
        isInteractive: true,

        child: Center(
          child: Icon.adaptive(
            sfSymbol: sfSymbol,
            material: material,
            size: 30,
          ),
        ),
      ),
    );
  }
}
