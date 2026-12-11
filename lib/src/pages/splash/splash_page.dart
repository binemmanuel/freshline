import 'package:natively/natively.dart';

import 'widgets/splash_background.dart';
import '../../widgets/logo.dart';

class const SplashPage({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const SplashBackground(child: Center(child: Logo.large()));
  }
}
