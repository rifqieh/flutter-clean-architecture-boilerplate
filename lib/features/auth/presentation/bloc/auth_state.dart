part of 'auth_bloc.dart';

class AuthState extends Equatable {
  const AuthState._({required this.status, this.user, this.errorMessage});

  const AuthState.initial() : this._(status: AuthStatus.initial);
  const AuthState.loading() : this._(status: AuthStatus.loading);
  const AuthState.authenticated(UserEntity user)
    : this._(status: AuthStatus.authenticated, user: user);
  const AuthState.unauthenticated()
    : this._(status: AuthStatus.unauthenticated);
  const AuthState.failure(String message)
    : this._(status: AuthStatus.failure, errorMessage: message);

  final AuthStatus status;
  final UserEntity? user;
  final String? errorMessage;

  @override
  List<Object?> get props => <Object?>[status, user, errorMessage];
}

enum AuthStatus { initial, loading, authenticated, unauthenticated, failure }
