import 'package:freshline/src/utils/icons.dart';
import 'package:freshline/src/utils/theme.dart';
import 'package:natively/natively.dart';

import '../data/onboarding_data.dart';

class OnboardingArt extends StatelessWidget {
  const OnboardingArt(this.page);

  final Intro page;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: .infinity,
      height: 400,

      child: Stack(
        alignment: .topCenter,

        children: [
          Positioned.fill(
            bottom: 23,
            top: 23,

            child: ClipRRect(
              borderRadius: const .all(.circular(26)),

              child: Image.asset(
                'assets/${page.asset}',
                alignment: page == .source ? const Alignment(.42, 0) : .center,
                semanticLabel: page.imageLabel,
                fit: .cover,
              ),
            ),
          ),

          Positioned(
            right: 16,
            left: 16,

            child: _BadgeRail(
              top: true,
              children: [
                if (page.index == Intro.values.last.index)
                  _ArtBadge.glass(page.tag)
                else
                  _ArtBadge(page.tag),

                _ArtBadge(page.status, dark: true),
              ],
            ),
          ),

          Positioned(
            bottom: 0,

            child: _BadgeRail(
              children: [
                for (final metric in page.metrics) _ArtBadge(metric),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeRail extends StatelessWidget {
  const _BadgeRail({required this.children, this.top = false});

  final List<Widget> children;
  final bool top;

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);

    return GlassContainer(
      tintColor: palette.introBadgeRail,
      shape: const .capsule(),
      padding: const .all(8),
      isInteractive: true,

      child: Row(
        mainAxisAlignment: top ? .spaceBetween : .center,
        mainAxisSize: top ? .max : .min,
        spacing: 5,

        children: children,
      ),
    );
  }
}

class _ArtBadge extends StatelessWidget {
  const _ArtBadge(this.item, {this.dark = false}) : glass = false;

  const _ArtBadge.glass(this.item, {this.dark = false}) : glass = true;

  final (String, Glyph) item;
  final bool glass;
  final bool dark;

  EdgeInsets get padding => const .symmetric(horizontal: 9, vertical: 8);

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);

    final content = Row(
      mainAxisSize: .min,

      children: [
        item.$2.icon(
          size: 13,
          color: dark ? FreshPalette.leaf : palette.teal,
        ),

        const SizedBox(width: 5),

        Text(
          item.$1,
          style: TextStyle(
            color: dark ? FreshPalette.onBrand : palette.ink,
            fontWeight: .w500,
            fontSize: 11.5,
          ),
        ),
      ],
    );

    if (glass) {
      return GlassContainer(
        shape: const .capsule(),
        isInteractive: true,
        padding: padding,
        child: content,
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: dark ? FreshPalette.forest : palette.panel,
        borderRadius: const .all(.circular(25)),
      ),

      padding: padding,
      child: content,
    );
  }
}
