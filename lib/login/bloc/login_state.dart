import 'package:equatable/equatable.dart';

enum LoginStatus { initial, submitting, success, failure }

class LoginState extends Equatable {
  final String email;
  final String password;
  final bool emailValid;
  final bool passwordValid;
  final LoginStatus status;
  final String? error;

  const LoginState({
    this.email = '',
    this.password = '',
    this.emailValid = false,
    this.passwordValid = false,
    this.status = LoginStatus.initial,
    this.error,
  });

  bool get isFormValid => emailValid && passwordValid;

  LoginState copyWith({
    String? email,
    String? password,
    bool? emailValid,
    bool? passwordValid,
    LoginStatus? status,
    String? error,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      emailValid: emailValid ?? this.emailValid,
      passwordValid: passwordValid ?? this.passwordValid,
      status: status ?? this.status,
      error: error,
    );
  }

  @override
  List<Object?> get props => [email, password, emailValid, passwordValid, status, error];
}
