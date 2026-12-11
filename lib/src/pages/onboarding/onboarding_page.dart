import 'dart:io';

import 'package:freshline/src/widgets/logo.dart';
import 'package:freshline/src/utils/theme.dart';
import 'package:natively/natively.dart';

import 'widgets/widgets.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);

    return Scaffold(
      extendBodyBehindAppBar: Platform.isAndroid,
      backgroundColor: palette.frost,

      appBar: AppBar(
        title: const Logo(),
        backgroundColor: Platform.isAndroid ? Colors.transparent : null,
        centerTitle: true,
      ),

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: palette.introGradient,
            stops: [0, 0.60, 0.93],
            end: .bottomCenter,
            begin: .topCenter,
          ),
        ),

        child: ListView(
          children: [
            const SizedBox(height: 20),

            OnboardingSlides(pageController),

            const SizedBox(height: 20),

            OnboardingPageIndicator(pageController),

            const SizedBox(height: 20),

            OnboardingSlideActions(
              pageController: pageController,
              onContinue: () => pageController.nextPage(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
              ),
            ),

            if (Platform.isAndroid) const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
