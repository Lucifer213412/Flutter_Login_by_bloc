import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_project_by_bloc/data/providers/authentication_services.dart';
import '../events/sign_up_events.dart';
import '../states/sign_up_states.dart';
import 'sign_up_logic.dart';
import '../../data/repositories/sign_up_repository.dart';

class SignUpBloc extends Bloc<SignUpEvents, SignUpBlocState> {
  SignUpLogic signUpLogic = SignUpLogic();
  SignUpRepository signUpRepository = SignUpRepository();

  SignUpBloc() : super(SignUpBlocState()) {
    on<OnUserNameChange>(onUserNameChange);
    on<OnEmailChange>(onEmailChange);
    on<OnPasswordChange>(onPasswordChange);
    on<OnPasswordChange2>(onPasswordChange);
    on<OnConfirmPasswordChange>(onConfirmPasswordChange);
    on<OnConfirmPasswordChange2>(onConfirmPasswordChange2);
    on<OnButtonPress>(onButtonPress);
  }
  void onEmailChange(event, emit) {
    emit(
      state.copyWith(
        email: event.email,
        emailError: signUpLogic.checkmail(event.email.toString()),
        // token: '',
        error: '',
      ),
    );
  }

  void onPasswordChange(event, emit) {
    emit(
      state.copyWith(
        password: event.password,
        passwordError: signUpLogic.checkPassword(event.password.toString()),
      ),
    );
  }

  void onPasswordChange2(event, emit) {
    emit(
      state.copyWith(
        confirmPasswordError: signUpLogic.checkConfirmPassword(
          state.password.toString(),
          state.confirmPassword.toString(),
        ),
      ),
    );
  }

  void onConfirmPasswordChange(event, emit) {
    emit(state.copyWith(confirmPassword: event.confirmPassword));
  }

  void onConfirmPasswordChange2(event, emit) {
    emit(
      state.copyWith(
        confirmPasswordError: signUpLogic.checkConfirmPassword(
          state.password.toString(),
          state.confirmPassword.toString(),
        ),
      ),
    );
  }

  void onUserNameChange(event, emit) {
    emit(
      state.copyWith(
        userName: event.userName,
        userNameError: signUpLogic.checkName(event.userName.toString()),
      ),
    );
  }

  void onButtonPress(event, emit)async  {
    emit(state.copyWith(isLoading: true));

    emit(
      state.copyWith(
        emailError: signUpLogic.checkmailAfterSignUp(state.email!),
        userNameError: signUpLogic.checkNameAfterSignUp(state.userName!),
        confirmPasswordError: signUpLogic.checkConfirmPasswordAfterSignUp(
          state.password!,
          state.confirmPassword!,
        ),
        passwordError: signUpLogic.checkPasswordAfterSignUp(state.password!),
      ),
    );
    if ((state.emailError.toString().isEmpty) &&
        (state.passwordError.toString().isEmpty) &&
        (state.confirmPasswordError.toString().isEmpty) &&
        (state.userNameError.toString().isEmpty)
        //  &&
        // (state.token!.isEmpty)
        ) {
      try {
        await 
        emit(
          state.copyWith(
            token: 
            AuthenticationServices.signUpWithEmailAndPassword(
              state.email.toString(),
              state.password.toString(),
            ).toString(),
          ),
        );
      } catch (e, stackTrace) {
        debugPrint('Auth error: $e');
        debugPrint('StackTrace: $stackTrace');
        emit(state.copyWith(error: e.toString(),isLoading: false));
      }
      emit(state.copyWith(isLoading: false));
    } else {
      emit(
        state.copyWith(
          isLoading: false,
          error: 'Enter textfield with proper format',
        ),
      );
    }
  }
}
