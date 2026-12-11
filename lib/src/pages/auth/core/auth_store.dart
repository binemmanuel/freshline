import 'package:natively/natively.dart';

import 'auth_state.dart';

class AuthStore() extends ValueNotifier<AuthState?> {
  this : super(null) {
    Future.delayed(const Duration(seconds: 1), () {
      value = const AuthState(authenticated: false);
    });
  }

  void signin() {
    value = const AuthState(authenticated: true);
    notifyListeners();
  }

  void signout() {
    value = const AuthState(authenticated: false);
    notifyListeners();
  }
}

/* 
class AuthStore() extends ValueNotifier<AuthState> {
  this : super(const AuthState()) {
    addListener(() => _controller.add(value));
  }

  final _controller = StreamController<AuthState>.broadcast();

  Stream<AuthState> get stream => _controller.stream;

  void signin() {
    value = const AuthState(authenticated: true);
  }

  void signout() {
    value = const AuthState(authenticated: false);
  }

  @override
  void dispose() {
    unawaited(_controller.close());
    super.dispose();
  }
}
 */
