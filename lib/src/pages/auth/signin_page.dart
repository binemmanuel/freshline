import 'package:freshline/src/pages/onboarding/data/data.dart';
import 'package:freshline/src/utils/screen.dart';
import 'package:freshline/src/utils/theme.dart' show FreshPalette;
import 'package:freshline/src/widgets/action_pill.dart';
import 'package:freshline/src/utils/router.dart';
import 'package:freshline/src/utils/icons.dart';
import 'package:natively/natively.dart';

class SigninPage extends StatelessWidget {
  const SigninPage({super.key});

  @override
  Widget build(BuildContext context) {
    final padding = Screen.safePadding(context);
    final palette = FreshPalette.of(context);

    return Scaffold(
      backgroundColor: palette.mint,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        
        actions: [
          IconButton.filledTonal(
            onPressed: Navigator.of(context).pop,
            icon: const Icon.adaptive(
              sfSymbol: SFSymbols.xmark,
              material: Icons.close,
            ),
          ),
        ],
      ),

      body: Padding(
        padding: padding,

        child: Column(
          crossAxisAlignment: .start,
          mainAxisSize: .min,

          children: [
            const Text('Continue with Email', style: TextStyle(fontSize: 24)),

            const SizedBox(height: 15),

            Text(
              'Choose a demo workspace.\nBoth use local sample data and nothing is real.',
              style: TextStyle(fontSize: 16, color: palette.muted),
            ),

            const SizedBox(height: 25),

            ActionPill(
              onPressed: () {
                authStore.signin();
                currentPage.value = Intro.values.first;
                Navigator.goPath(context, '/workspace');
              },
              'Open active workspace',
              glyph: Glyph.forward,
            ),

            const SizedBox(height: 10),

            ActionPill(
              'Start a new workspace',
              onPressed: () {},
              outline: palette.line,
              glyph: Glyph.forward,
              fill: palette.frost,
              color: palette.teal,
            ),
          ],
        ),
      ),
    );
  }
}
