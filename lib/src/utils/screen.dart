import 'package:natively/natively.dart';

abstract final class Screen {
  static bool mobile(BuildContext context) {
    return MediaQuery.sizeOf(context).width < 670;
  }

  static bool table(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= 670 && width < 1200;
  }

  static bool desktop(BuildContext context) {
    return MediaQuery.sizeOf(context).width >= 1200;
  }

  static EdgeInsets safePadding(BuildContext context, [double space = 20]) {
    final padding = MediaQuery.paddingOf(context);

    return .all(space).copyWith(
      right: space + padding.right,
      left: space + padding.left,
    );
  }
}
