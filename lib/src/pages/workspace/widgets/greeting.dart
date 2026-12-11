import 'package:freshline/src/utils/theme.dart';
import 'package:natively/natively.dart';

class Greeting extends StatelessWidget {
  const Greeting({super.key, required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);

    return Column(
      crossAxisAlignment: .start,
      mainAxisAlignment: .center,

      children: [
        Text(
          active ? 'Good Morning!' : 'Welcome to FreshLine',
          style: TextStyle(fontSize: 14, color: palette.muted),
        ),

        const SizedBox(height: 2),

        const Text(
          'Timilehin Oladapo',
          style: const TextStyle(fontSize: 20, fontWeight: .w700),
        ),
      ],
    );
  }
}
