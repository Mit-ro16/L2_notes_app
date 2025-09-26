part of 'login_bloc.dart';

@immutable
sealed class LoginEvent {}

final class InitialLoginEvent extends LoginEvent {}

final class SignInEvent extends LoginEvent {
  final String email;
  final String password;

  SignInEvent({required this.email, required this.password});
}

final class SignUpEvent extends LoginEvent {
  final String email;
  final String password;

  SignUpEvent({required this.email, required this.password});
}
