import 'package:freshline/src/widgets/action_pill.dart';
import 'package:freshline/src/utils/router.dart';
import 'package:freshline/src/utils/screen.dart';
import 'package:freshline/src/utils/theme.dart';
import 'package:freshline/src/utils/icons.dart';
import 'package:natively/natively.dart';


import '../widgets/widgets.dart';

class AccountTab extends StatelessWidget {
  const AccountTab({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.brightnessOf(context) == .dark;
    final palette = FreshPalette.of(context);

    return ListView(
      padding: Screen.safePadding(context),

      children: [
        const Panel(child: Text('Active workspace · Timilehin Oladapo')),

        const SizedBox(height: 20),

        ActionPill(
          'View payout account',
          onPressed: () {},
          glyph: Glyph.northeast,
          stretch: false,
          height: 48,
        ),

        const SizedBox(height: 20),

        ActionPill(
          color: dark ? Colors.white : Colors.black,
          onPressed: () async {
            final confirm = await showSignoutDialog(context);

            if (!confirm) return;

            authStore.signout();
          },
          fill: palette.mint,
          'Sign out',
        ),

        const SizedBox(height: 80),

        const MorphLiquidGlass(),
      ],
    );
  }

  Future<bool> showSignoutDialog(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => const AlertDialog(
        content: Text('Are you sure you want to sign out?'),

        actions: [
          AlertDialogAction(
            androidButton: .negative,
            child: Text('No'),
            result: false,
          ),

          AlertDialogAction(
            androidButton: .positive,
            child: const Text('Yes'),
            style: .destructive,
            iosPreferred: true,
            result: true,
          ),
        ],
      ),
    );

    return confirm ?? false;
  }
}
