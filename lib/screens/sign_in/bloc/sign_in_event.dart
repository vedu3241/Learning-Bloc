import 'package:equatable/equatable.dart';

abstract class SignInEvent extends Equatable {
  const SignInEvent();
  @override
  List<Object> get props => [];
}

class SignInEmailTextChangedEvent extends SignInEvent {
  final String email;
  const SignInEmailTextChangedEvent(this.email);
  @override
  List<Object> get props => [email];
}

class SignInPasswordTextChangedEvent extends SignInEvent {
  final String password;
  const SignInPasswordTextChangedEvent(this.password);
  @override
  List<Object> get props => [password];
}

class SignInSubmittedEvent extends SignInEvent {}
