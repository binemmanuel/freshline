import 'package:natively/natively.dart';

import '../pages/auth/core/auth_store.dart';
import '../pages/pages.dart';

final authStore = AuthStore();

final router = Router(
  debugLogDiagnostics: true,
  refreshListenable: authStore,
  defaultLocation: '/',

  guard: (state) {
    // return null;

    final path = state.location.path;
    final authenticated = authStore.value?.authenticated;

    if (authenticated == null) {
      return path == '/' ? null : '/';
    }

    final isOnboarding = path == '/onboarding';
    final isAuth = path == '/auth' || path.startsWith('/auth/');

    if (authenticated) {
      return path == '/' || isOnboarding || isAuth ? '/workspace' : null;
    }

    return isOnboarding || isAuth ? null : '/onboarding';
  },

  routes: [
    NativeRoute(
      path: '/',
      builder: (context, state) => const SplashPage(),
    ),

    NativeRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingPage(),
    ),

    NativeRoute(
      path: '/auth',
      guard: (state) {
        if (state.location.path == '/auth') return '/auth/signin';
        return null;
      },

      routes: [
        NativeRoute(
          path: '/signin',
          presentation: .sheet(
            ios: .new(initialDetent: .content, detents: [.content]),
            android: .new(initialStop: .content, stops: [.content]),
          ),
          builder: (context, state) => const SigninPage(),
        ),

        NativeRoute(
          path: '/google/signin',
          presentation: .sheet(
            ios: .new(initialDetent: .content, detents: [.content]),
            android: .new(initialStop: .content, stops: [.content]),
          ),
          builder: (context, state) => const GoogleSigninPage(),
        ),
      ],
    ),

    NativeRoute(
      path: '/workspace',
      builder: (context, state) => const WorkspacePage(),

      routes: [
        NativeRoute(
          path: '/notifications',
          builder: (context, state) => const NotificationsPage(),
        ),
      ],
    ),
  ],
);
