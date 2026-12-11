import 'package:natively/natively.dart';

import 'utils/router.dart';
import 'utils/theme.dart';

class const App({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return NativeApp.router(
      darkTheme: FreshPalette.dark.theme,
      theme: FreshPalette.light.theme,

      router: router,
    );
  }
}
