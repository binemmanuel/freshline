import 'package:natively/natively.dart';

class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.brightnessOf(context) == .dark;

    return MenuAnchor(
      menuChildren: [
        MenuItemButton(
          onPressed: () {},
          leadingIcon: const Icon.adaptive(
            material: Icons.check_circle_outline,
            sfSymbol: SFSymbols.checkmarkCircle,
          ),
          child: const Text('Read all'),
        ),

        MenuItemButton(
          onPressed: () {},
          leadingIcon: const Icon.adaptive(
            sfSymbol: SFSymbols.checkmarkBubble,
            material: Icons.message_outlined,
          ),
          child: const Text('Select all'),
        ),
      ],

      builder: (context, controller, child) => TextButton(
        onPressed: controller.open,
        // tooltip: 'Options',

        ios: const IOSButtonStyle(
          controlSize: .large,
          appearance: .glass,
        ),
        child: const Text('Menu'),

        /*  ios: IOSBarItemStyle.standalone(
          foregroundColor: dark ? Colors.white : Colors.black,
        ), */
        /* icon: const Icon.adaptive(
          sfSymbol: SFSymbols.ellipsis,
          material: Icons.more_horiz,
        ), */
      ),
    );
  }
}
