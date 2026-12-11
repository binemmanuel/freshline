import 'package:freshline/src/utils/screen.dart';
import 'package:natively/natively.dart';

import '../widgets/widgets.dart';

class OverviewTab extends StatelessWidget {
  const OverviewTab({super.key});

  @override
  Widget build(BuildContext context) {
    final padding = Screen.safePadding(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final largeScreens = constraints.maxWidth > 600;

        return ListView(
          padding: padding,

          children: [
            Flex(
              direction: largeScreens ? .horizontal : .vertical,
              crossAxisAlignment: .start,

              spacing: 30,
              children: [
                if (largeScreens) ...const [
                  Expanded(
                    child: Column(
                      mainAxisSize: .min,
                      spacing: 14,
                      children: [ReadyCard(), PayoutBanner()],
                    ),
                  ),

                  Expanded(child: Pipeline()),
                ] else ...const [
                  Column(
                    mainAxisSize: .min,
                    spacing: 14,
                    children: [ReadyCard(), PayoutBanner()],
                  ),

                  Pipeline(),
                ],
              ],
            ),
          ],
        );
      },
    );
  }
}
