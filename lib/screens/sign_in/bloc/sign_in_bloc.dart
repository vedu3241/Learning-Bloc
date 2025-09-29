import 'package:email_validator/email_validator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_bloc/screens/sign_in/bloc/sign_in_event.dart';
import 'package:learn_bloc/screens/sign_in/bloc/sign_in_state.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  SignInBloc() : super(SignInState()) {
    // on<SignInEvent>((event, emit) {
    //   // TODO: implement event handler
    // });

    on<SignInEmailTextChangedEvent>(
      (event, emit) {
        final isValid = EmailValidator.validate(event.email);
        emit(state.copyWith(
          email: event.email,
          isEmailValid: isValid,
          isFormValid: isValid && state.isPasswordValid,
        ));
      },
    );

    on<SignInPasswordTextChangedEvent>(
      (event, emit) {
        final isValid = event.password.length > 5;
        emit(state.copyWith(
          password: event.password,
          isPasswordValid: isValid,
          isFormValid: isValid && state.isEmailValid,
        ));
      },
    );

    on<SignInSubmittedEvent>(
      (event, emit) async {
        if (state.isFormValid) {
          emit(state.copyWith(isSubmitting: true));

          //Delay
          await Future.delayed(const Duration(seconds: 2));

          emit(state.copyWith(isSubmitting: false, isSuccess: true));
        }
      },
    );
  }
}
