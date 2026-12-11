import 'package:freshline/src/pages/onboarding/data/data.dart';
import 'package:freshline/src/widgets/action_pill.dart';
import 'package:natively_widgets/natively_widgets.dart';
import 'package:freshline/src/utils/icons.dart';
import 'package:freshline/src/utils/theme.dart';
import 'package:natively/natively.dart';

class OnboardingSlideActions extends StatelessWidget {
  const OnboardingSlideActions({
    super.key,
    required this.pageController,
    this.onContinue,
  });

  final PageController pageController;
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);

    return SafeArea(
      child: ValueListenableBuilder(
        valueListenable: currentPage,
        builder: (context, page, child) {
          return Padding(
            padding: const .symmetric(horizontal: 20),

            child: Column(
              children: [
                if (page == Intro.values.last) ...[
                  ActionPill(
                    'Continue with Email',
                    onPressed: () {
                      Navigator.pushPath(context, '/auth/signin');
                    },
                    height: 56,
                  ),

                  const SizedBox(height: 10),

                  ActionPill(
                    'Continue with Google',
                    onPressed: () {
                      Navigator.pushPath(context, '/auth/google/signin');
                    },
                    outline: palette.line,
                    fill: palette.panel,
                    color: palette.ink,
                    height: 56,
                  ),
                ] else
                  ActionPill(
                    'Continue',
                    onPressed: onContinue,
                    glyph: Glyph.forward,
                    height: 56,
                  ),

                const SizedBox(height: 15),

                Row(
                  mainAxisAlignment: .center,

                  children: [
                    Text(
                      'Already have an account?',
                      style: TextStyle(color: palette.muted, fontSize: 13),
                    ),

                    SizedBox(
                      height: 36,

                      child: TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          padding: const .symmetric(horizontal: 5),
                          foregroundColor: palette.teal,
                        ),

                        child: Text(
                          'Sign in',
                          style: TextStyle(color: palette.teal, fontSize: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
