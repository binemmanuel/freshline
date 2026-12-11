import 'package:freshline/src/pages/onboarding/data/onboarding_data.dart';
import 'package:freshline/src/utils/theme.dart';
import 'package:natively/natively.dart';

class OnboardingPageIndicator extends StatefulWidget {
  const OnboardingPageIndicator(this.controller, {super.key});

  final PageController controller;

  @override
  State<OnboardingPageIndicator> createState() =>
      _OnboardingPageIndicatorState();
}

class _OnboardingPageIndicatorState extends State<OnboardingPageIndicator> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_pageMoved);
  }

  @override
  void didUpdateWidget(OnboardingPageIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_pageMoved);
      widget.controller.addListener(_pageMoved);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_pageMoved);
    super.dispose();
  }

  void _pageMoved() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);
    final controller = widget.controller;
    final position = controller.hasClients ? controller.page : null;
    final page = (position ?? controller.initialPage.toDouble()).clamp(
      0.0,
      (Intro.values.length - 1).toDouble(),
    );

    return SafeArea(
      child: Row(
        mainAxisAlignment: .center,
        spacing: 4,

        children: [
          for (final entry in Intro.values)
            _PagePill(
              weight: (1 - (page - entry.index).abs()).clamp(0.0, 1.0),
              active: palette.teal,
              inactive: palette.line,
            ),
        ],
      ),
    );
  }
}

class _PagePill extends StatelessWidget {
  const _PagePill({
    required this.weight,
    required this.active,
    required this.inactive,
  });

  final double weight;
  final Color active;
  final Color inactive;

  @override
  Widget build(BuildContext context) {
    int channel(int start, int end) => (start + (end - start) * weight).round();
    final color = Color(
      channel(inactive.alpha, active.alpha) << 24 |
          channel(inactive.red, active.red) << 16 |
          channel(inactive.green, active.green) << 8 |
          channel(inactive.blue, active.blue),
    );

    return Container(
      width: 8 + 16 * weight,
      height: 8,

      decoration: BoxDecoration(
        color: color,
        borderRadius: const .all(.circular(4)),
      ),
    );
  }
}
