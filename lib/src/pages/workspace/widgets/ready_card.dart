import 'package:freshline/src/utils/icons.dart';
import 'package:freshline/src/widgets/action_pill.dart';
import 'package:freshline/src/widgets/forest_panel.dart';
import 'package:freshline/src/utils/theme.dart';
import 'package:natively/natively.dart';

class ReadyCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ForestPanel(
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisSize: .min,

        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            mainAxisSize: .min,

            children: [
              Container(
                padding: const .symmetric(horizontal: 10, vertical: 7),

                decoration: BoxDecoration(
                  border: .all(color: FreshPalette.darkLine),
                  borderRadius: const .all(.circular(20)),
                  color: FreshPalette.brandControl,
                ),

                child: Row(
                  mainAxisSize: .min,
                  children: [
                    Glyph.truck.icon(size: 15, color: FreshPalette.leaf),

                    const SizedBox(width: 5),

                    const Text(
                      'READY TO MOVE',
                      style: const TextStyle(
                        color: FreshPalette.onBrand,
                        fontWeight: .w600,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),

              const Text(
                'Within 30 km of you',
                style: const TextStyle(
                  color: FreshPalette.onForest,
                  fontSize: 12,
                ),
              ),
            ],
          ),

          const SizedBox(height: 9),

          const Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '1,240',
                  style: TextStyle(
                    color: FreshPalette.onBrand,
                    fontWeight: .w700,
                    fontSize: 46,
                  ),
                ),

                TextSpan(
                  text: ' kg',
                  style: TextStyle(
                    color: FreshPalette.onBrand,
                    fontWeight: .w600,
                    fontSize: 24,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 4),

          const Text(
            'Tomatoes available from 18 producers nearby',
            style: TextStyle(fontSize: 14, color: FreshPalette.onForest),
          ),

          const SizedBox(height: 15),

          const Divider(),

          const SizedBox(height: 12),

          LayoutBuilder(
            builder: (context, constraints) {
              final wild = constraints.maxWidth > 600;

              return Flex(
                direction: wild ? .vertical : .horizontal,
                mainAxisSize: .min,
                spacing: 20,

                children: [
                  if (!wild) ...const [
                    Expanded(child: AvgPriceAndTotalGrade()),

                    Expanded(flex: 1, child: ViewSuppliersButton()),
                  ] else ...const [
                    AvgPriceAndTotalGrade(),

                    ViewSuppliersButton(),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _QuickStat extends StatelessWidget {
  const new(this.label, this.value, {this.dark = false});

  final String label;
  final String value;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);

    return Column(
      crossAxisAlignment: .start,

      children: [
        Text(
          label,
          style: TextStyle(
            color: dark ? FreshPalette.onForest : palette.muted,
            fontSize: 12,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          value,
          style: TextStyle(
            color: dark ? FreshPalette.onBrand : palette.ink,
            fontWeight: .w600,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}

class AvgPriceAndTotalGrade extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: _QuickStat('Avg price', '₦620/kg', dark: true)),

        Expanded(child: _QuickStat('Top grade', 'A · 92%', dark: true)),
      ],
    );
  }
}

class ViewSuppliersButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ActionPill(
      color: FreshPalette.forest,
      fill: FreshPalette.leaf,
      glyph: Glyph.northeast,
      'View suppliers',
      onPressed: () {},
      fontSize: 14,
      height: 44,
    );
  }
}
