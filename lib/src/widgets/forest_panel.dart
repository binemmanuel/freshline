import 'package:freshline/src/utils/theme.dart';
import 'package:freshline/src/widgets/user_avatar.dart';
import 'package:natively/natively.dart';

class ForestPanel extends StatelessWidget {
  const new({
    required this.child,
    this.radius = 22,
    this.padding = const .all(18),
  });

  final Widget child;
  final double radius;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: .all(.circular(radius)),

      child: Container(
        color: FreshPalette.forest,

        child: Stack(
          children: [
            const Positioned(
              right: -54,
              top: -74,

              child: UserAvatar(
                size: 190,
                fill: FreshPalette.brandMotifTop,

                child: SizedBox(),
              ),
            ),

            const Positioned(
              left: -60,
              bottom: -64,

              child: UserAvatar(
                size: 148,
                fill: FreshPalette.brandMotifBottom,

                child: SizedBox(),
              ),
            ),

            Padding(padding: padding, child: child),
          ],
        ),
      ),
    );
  }
}
