import 'package:freshline/src/widgets/action_pill.dart';
import 'package:freshline/src/utils/screen.dart';
import 'package:freshline/src/utils/icons.dart';
import 'package:natively/natively.dart';

import '../widgets/widgets.dart';

class InventoryTab extends StatelessWidget {
  const InventoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: Screen.safePadding(context),

      children: [
        const Panel(
          child: const Text(
            'Nearby lots are available from Adeyemi Family Farms.',
          ),
        ),

        const SizedBox(height: 20),

        ActionPill(
          'Browse nearby lots',
          onPressed: () {},
          glyph: Glyph.northeast,
          stretch: false,
          height: 48,
        ),
      ],
    );
  }
}
