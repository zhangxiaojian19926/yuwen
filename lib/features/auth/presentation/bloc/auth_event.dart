part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthCheckRequested extends AuthEvent {}

class SendSmsCodeRequested extends AuthEvent {
  final String phone;

  const SendSmsCodeRequested(this.phone);

  @override
  List<Object?> get props => [phone];
}

class LoginWithCodeRequested extends AuthEvent {
  final String phone;
  final String code;

  const LoginWithCodeRequested({required this.phone, required this.code});

  @override
  List<Object?> get props => [phone, code];
}

class LogoutRequested extends AuthEvent {}
