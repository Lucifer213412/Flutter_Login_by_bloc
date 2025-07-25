class SignUpBlocState {
  final String? email;
  final String? password;
  final String? confirmPassword;
  final String? userName;
  final bool isLoading;
  final String? emailError;
  final String? passwordError;
  final String? confirmPasswordError;
  final String? userNameError;
  final String? token;
  final String? error;
  SignUpBlocState({
    this.email,
    this.password,
    this.confirmPassword,
    this.userName,
    this.isLoading = false,
    this.emailError,
    this.passwordError,
    this.confirmPasswordError,
    this.userNameError,
    this.token,
    this.error,
  });

  SignUpBlocState copyWith({
    String? email,
    String? password,
    String? confirmPassword,
    String? userName,
    bool? isLoading,
    String? emailError,
    String? passwordError,
    String? confirmPasswordError,
    String? userNameError,
    String? token,
    String? error,
  }) {
    return SignUpBlocState(
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      userName: userName ?? this.userName,
      isLoading: isLoading ?? this.isLoading,
      emailError: emailError ?? this.emailError,
      passwordError: passwordError ?? this.passwordError,
      confirmPasswordError: confirmPasswordError ?? this.confirmPasswordError,
      userNameError: userNameError ?? this.userNameError,
      token: token ?? this.token,
      error: error ?? this.error
    );
  }
}

// class SignUpBlocInitialState extends SignUpBlocState {
//   final String? email;
//   final String? password;
//   final String? confirmPassword;
//   final String? userName;
//   final bool isLoading;
//   final String? emailError;
//   final String? passwordError;
//   final String? confirmPasswordError;
//   final String? userNameError;
//   final String? token;
//   final String? error;
//   SignUpBlocInitialState({
//     this.email,
//     this.password,
//     this.confirmPassword,
//     this.userName,
//     this.isLoading = false,
//     this.emailError,
//     this.passwordError,
//     this.confirmPasswordError,
//     this.userNameError,
//     this.token,
//     this.error,
//   });
//   SignUpBlocInitialState copyWith({
//     String? email,
//     String? password,
//     String? confirmPassword,
//     String? userName,
//     bool? isLoading,
//     bool? isPassValid,
//     bool? isConfirmPassValid,
//     bool? isEmailValid,
//     bool? isUserNameValid,
//     String? emailError,
//     String? passwordError,
//     String? confirmPasswordError,
//     String? userNameError,
//     String? token,
//     String? error
//   }) {
//     return SignUpBlocInitialState(
//       email: email ?? this.email,
//       password: password ?? this.password,
//       confirmPassword: confirmPassword ?? this.confirmPassword,
//       userName: userName ?? this.userName,
//       isLoading: isLoading ?? this.isLoading,
//       emailError: emailError ?? this.emailError,
//       passwordError: passwordError ?? this.passwordError,
//       confirmPasswordError: confirmPasswordError ?? this.confirmPasswordError,
//       userNameError: userNameError ?? this.userNameError,
//       token: token ?? this.token,
//       error: error ?? this.error
//     );
//   }
// }



