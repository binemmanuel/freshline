import 'dart:io';

import 'package:freshline/src/pages/onboarding/data/data.dart';
import 'package:freshline/src/utils/screen.dart';
import 'package:freshline/src/utils/theme.dart';
import 'package:natively/natively.dart';

import 'widgets.dart';

class OnboardingSlides extends StatelessWidget {
  const OnboardingSlides(this.pageController, {super.key});

  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    MediaQuery.textScaleFactorOf(context);

    return SizedBox(
      height: size.height * (Screen.mobile(context) ? .56 : .59),
      child: PageView.builder(
        itemCount: Intro.values.length,
        controller: pageController,

        onPageChanged: (value) {
          currentPage.value = Intro.fromIndex(value);
        },

        itemBuilder: (context, index) {
          final page = Intro.values[index];

          return SafeArea(
            child: Padding(
              padding: const .symmetric(horizontal: 20),

              child: Flex(
                direction: Screen.mobile(context) ? .vertical : .horizontal,
                spacing: 15,

                children: [
                  if (Platform.isAndroid) const SizedBox(height: 15),

                  Flexible(child: OnboardingArt(page)),

                  if (Screen.mobile(context)) ...[
                    _Details(page),
                  ] else ...[
                    Expanded(child: _Details(page)),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Details extends StatelessWidget {
  const _Details(this.page, {super.key});

  final Intro page;

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);

    return Padding(
      padding: const .symmetric(horizontal: 15),

      child: Column(
        crossAxisAlignment: Screen.mobile(context) ? .center : .start,
        mainAxisAlignment: .center,
        spacing: 12,
        children: [
          Text(
            textAlign: Screen.mobile(context) ? .center : .start,
            style: const TextStyle(fontWeight: .w500, fontSize: 38),
            page.title,
          ),

          Text(
            textAlign: Screen.mobile(context) ? .center : .start,
            style: TextStyle(fontSize: 16, color: palette.muted),
            page.description,
          ),
        ],
      ),
    );
  }
}
