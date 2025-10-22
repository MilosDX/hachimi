import 'package:equatable/equatable.dart';

enum LoginStatus { idle, loading, success, failure }

class LoginState extends Equatable {
  final bool rememberMe;
  final LoginStatus status;
  final String? errorMessage;

  const LoginState({
    this.rememberMe = false,
    this.status = LoginStatus.idle,
    this.errorMessage,
  });

  LoginState copyWith({
    bool? rememberMe,
    LoginStatus? status,
    String? errorMessage,
  }) => LoginState(
    rememberMe: rememberMe ?? this.rememberMe,
    status: status ?? this.status,
    errorMessage: errorMessage,
  );

  @override
  List<Object?> get props => [rememberMe, status, errorMessage];
}