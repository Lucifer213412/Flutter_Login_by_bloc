// import 'package:flutter_bloc/flutter_bloc.dart';

// import '../states/login_state.dart';
// import '../events/login_events.dart';
// import '../../data/repositories/LoginRepository.dart';
// class Logic {

//   final LoginRepository loginRepository = LoginRepository();

//     bool isEmailVal = true;
//   bool isPassVal = true;
//   bool isLoading = false;
//   String emailError = '';
//   String PassError = '';

//    Future<void> _onLoginButtonPressed(
//     LoginButtonPressed event,
//     Emitter<LoginState> emit,

//   ) async {
//     await checkmailAfterlogin(event.email);
//     await checkpassAfterlogin(event.password);
//     emit(
//       LoginInitial(
//         isEmailValid: isEmailVal,
//         isPasswordValid: isPassVal,
//         emailError: emailError,
//         PassError: PassError,
//       ),
//     );
 

//     if (isEmailVal && isPassVal) {
//       emit(LoginInitial(isLoading: true));
//       try {
//         final response = await loginRepository.login(
//           event.email,
//           event.password,
//         );
//         emit(LoginInitial(response: response, isLoading: false));
//         if (response!.token != null && response.token.isNotEmpty) {
//           emit(LoginSuccessState(response: response.token));
//           emit(LoginInitial(token: response.token));
//         } else {
//           emit(LoginErrorState(response: response.token, isloading: false));
//         }
//       } catch (e) {
//         return;
//       }
//     }


//     return;
//   }

//   void _onEmailChange(OnEmailChange event, Emitter<LoginState> emit) {
//     print('Email Changed before return');
//     checkmail(event.email);
//     print('is email vali after checkmail in on mail change $isEmailVal');

//     emit(
//       LoginInitial(
//         email: event.email,
//         isEmailValid: isEmailVal,
//         emailError: emailError,
//       ),
//     );
//     print('is email vali after checkmail in on mail change $isEmailVal');

//     return;
//   }

//   void _onPasswordChange(OnPasswordChange event, Emitter<LoginState> emit) {
//     print('Password Changed before return');
//     checkpass(event.password);
//     print('is password valid $isPassVal');
//     emit(
//       LoginInitial(
//         password: event.password,
//         isPasswordValid: isPassVal,
//         PassError: PassError,
//       ),
//     );
//     return;
//   }

//   checkmail(String email) {
//     if (email.length > 20) {
//       isEmailVal = false;
//       emailError = 'Email must be at less than 20 characters';
//     } else {
//       isEmailVal = true;
//       emailError = '';
//     }
//   }

//   checkmailAfterlogin(String email) {
//     if (email.isEmpty) {
//       isLoading = false;
//       isEmailVal = false;
//       emailError = 'Email is required';

//       return;
//       // Set email error message
//     } else if (email.length < 5 || !email.contains('@') || !email.contains('.')
//     //  ||!email.contains('com')
//     ) {
//       isLoading = false;
//       isEmailVal = false;
//       emailError = 'Email is invalid please enter valid email';
//       return;
//       // Reset loading state
//     } else if (email.length > 23) {
//       isLoading = false;
//       isEmailVal = false;
//       emailError = 'Email is invalid please enter valid email less than 23';
//       return;
//       // Reset loading state
//     } else {
//       isEmailVal = true; // Set email validation state to true
//       emailError = '';
//       return;
//       // Reset email error message
//     }
//   }

//   checkpass(String pass) {
//     if (pass.length > 20) {
//       isPassVal = false;
//       PassError =
//           'Password must be at least 6 characters and at less than 20 characters';
//     } else {
//       isPassVal = true;
//       PassError = '';
//     }
//   }

//   checkpassAfterlogin(String password) {
  
//     if (password.isEmpty) {
//       isLoading = false;
//       isPassVal = false;
//       PassError = "Password is required";
//       return; // Reset loading state
//     } else if (password.length < 6) {
//       isLoading = false;
//       isPassVal = false;
//       PassError = 'Password must be least 6 character';
//       return; // Reset loading state
//     } else if (password.length > 20) {
//       isLoading = false;
//       isPassVal = false;
//       PassError = 'Password must be less than 20 character';
//       return; // Reset loading state
//     } else {
//       isPassVal = true;
//       PassError = "";
//       return; // Reset password error message
//     }
//   }

// }