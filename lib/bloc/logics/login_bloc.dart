import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../states/login_state.dart';
import '../events/login_events.dart';
import '../../data/repositories/login_repository.dart';

class LoginBloc extends Bloc<LoginEvents, LoginState> {
  final LoginRepository loginRepository = LoginRepository();

  bool isEmailVal = true;
  bool isPassVal = true;
  bool isLoading = false;
  String emailError = '';
  String passError = '';
  FirebaseAuth auth = FirebaseAuth.instance;

  LoginBloc() : super(LoginState()) {
    on<OnEmailChange>(_onEmailChange);
    on<OnPasswordChange>(_onPasswordChange);
    on<LoginButtonPressed>(_onLoginButtonPressed);
    on<LoginWithGoogle>(_onLoginWithGoogle);
    on<LoginWithPhone>(_onLoginWithPhone);
    // on<OnPhoneNumberComplete>(_onLoginWithPhone);
  }

  Future<void> _onLoginButtonPressed(
    LoginButtonPressed event,
    Emitter<LoginState> emit,
  ) async {
    await checkmailAfterlogin(event.email);
    await checkpassAfterlogin(event.password);

    emit(
      OnEmailPassChange(
        isEmailValid: isEmailVal,
        emailError: emailError,
        passError: passError,
        isPasswordValid: isPassVal,
      ),
    );

    if (isEmailVal && isPassVal) {
      emit(LoginLoadingState(isLoading: true));

      try {
        final user = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: event.email,
          password: event.password,
        );
        emit(LoginSuccessState(token: user.user!.uid));

        debugPrint("provider id =${user.additionalUserInfo!.providerId}");
      } catch (e, stackTrace) {
        debugPrint("auth----------------error$e");
        debugPrint('stack trace $stackTrace');
        emit(LoginErrorState(error: e.toString()));
        print(e.toString());
      }
    }
    return;
  }

  void _onEmailChange(OnEmailChange event, Emitter<LoginState> emit) {
    checkmail(event.email.toString());
    emit(
      OnEmailPassChange(
        email: event.email,
        isEmailValid: isEmailVal,
        emailError: emailError,
      ),
    );

    return;
  }

  void _onPasswordChange(OnPasswordChange event, Emitter<LoginState> emit) {
    checkpass(event.password);
    emit(
      OnEmailPassChange(
        password: event.password,
        isPasswordValid: isPassVal,
        passError: passError,
      ),
    );
    return;
  }

  void checkmail(String email) {
    if (email.length > 30) {
      isEmailVal = false;
      emailError = 'Email must be at less than 30 characters';
    } else {
      isEmailVal = true;
      emailError = '';
    }
  }

  dynamic checkmailAfterlogin(String email) {
    if (email.isEmpty) {
      isLoading = false;
      isEmailVal = false;
      emailError = 'Email is required';

      return;
      // Set email error message
    } else if (email.length < 5 || !email.contains('@') || !email.contains('.')
      //  ||!email.contains('com')
    ) {
      isLoading = false;
      isEmailVal = false;
      emailError = 'Email is invalid please enter valid email';
      return;
      // Reset loading state
    } else if (email.length > 23) {
      isLoading = false;
      isEmailVal = false;
      emailError = 'Email is invalid please enter valid email less than 23';
      return;
      // Reset loading state
    } else {
      isEmailVal = true;
      // Set email validation state to true
      emailError = '';
      return;
      // Reset email error message
    }
  }

  void checkpass(String pass) {
    if (pass.length > 20) {
      isPassVal = false;
      passError =
          'Password must be at least 6 characters and at less than 20 characters';
    } else {
      isPassVal = true;
      passError = '';
    }
  }

  dynamic checkpassAfterlogin(String password) {
    if (password.isEmpty) {
      isLoading = false;
      isPassVal = false;
      passError = "Password is required";
      return; // Reset loading state
    } else if (password.length < 6) {
      isLoading = false;
      isPassVal = false;
      passError = 'Password must be least 6 character';
      return; // Reset loading state
    } else if (password.length > 20) {
      isLoading = false;
      isPassVal = false;
      passError = 'Password must be less than 20 character';
      return; // Reset loading state
    } else {
      isPassVal = true;
      passError = "";
      return; // Reset password error message
    }
  }

  Future<void> _onLoginWithPhone(
    LoginWithPhone event,
    Emitter<LoginState> emit,
  ) async {
    // emit(LoginLoadingState(isLoading: true));
    try {
      final user = await signInWithPhone(event.phoneNumber);
      print('onphone');
      // emit(LoginSuccessState(token: user.user!.uid));
    } catch (e, stackTrace) {
      debugPrint("auth-error$e");
      debugPrint('stack trace $stackTrace');
      emit(LoginErrorState(error: e.toString()));
    }
  }

  Future<void> signInWithPhone(String? phoneNumber) async {
    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: '+917055665996',
      verificationCompleted: (PhoneAuthCredential credential) async {
        await auth.signInWithCredential(credential);
        print('verifictaion comp');
      },
      verificationFailed: (FirebaseAuthException e) {
        if (e.code == 'invalid-phone-number') {
          print('The provided phone number is not valid.');
        }
        print('verifictaion failed');
      },
      codeSent: (String verificationId, int? resendToken) async {
        // Update the UI - wait for the user to enter the SMS code
        String smsCode = 'xxxx';
        print('code sent');

        // Create a PhoneAuthCredential with the code
        PhoneAuthCredential credential = PhoneAuthProvider.credential(
          verificationId: verificationId,
          smsCode: smsCode,
        );

        // Sign the user in (or link) with the credential
        await auth.signInWithCredential(credential);
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        print('code autoretirveal');
        // Auto-resolution timed out...
      },
    );
  }

  Future<void> _onLoginWithGoogle(
    LoginWithGoogle event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoadingState(isLoading: true));
    try {
      final user = await signInWithGoogle();
      emit(LoginSuccessState(token: user.user!.uid));
    } catch (e, stackTrace) {
      debugPrint("auth-error$e");
      debugPrint('stack trace $stackTrace');
      emit(LoginErrorState(error: e.toString()));
    }
  }

  Future<UserCredential> signInWithGoogle() async {
    if (kIsWeb) {
      final GoogleAuthProvider provider = GoogleAuthProvider();
      return await FirebaseAuth.instance.signInWithPopup(provider);
    } else {
      // Trigger the authentication flow (mobile)
      final GoogleSignInAccount googleUser = await GoogleSignIn.instance
          .authenticate();
      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      // Create a new credential
      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      // Once signed in, return the UserCredential
      return await FirebaseAuth.instance.signInWithCredential(credential);
    }
  }
}
