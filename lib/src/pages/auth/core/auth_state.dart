class const AuthState({final bool authenticated = false}) {
  AuthState copyWith({bool? authenticated}) => AuthState(
    authenticated: authenticated ?? this.authenticated,
  );
}
