class LoginState {
  const LoginState();
}

class LoginInitial extends LoginState {}

class OnEmailPassChange extends LoginState {
  final String? email;
  final bool isEmailValid;
  final String? emailError;
   final String password;
  final bool isPasswordValid;
  final String? passError;
  OnEmailPassChange({
    this.email,
    this.isEmailValid = false,
    this.emailError,
    this.password = '',
    this.isPasswordValid = false,
    this.passError,
  });}


class LoginLoadingState extends LoginState {
  final bool? isLoading;

  LoginLoadingState({this.isLoading,});
}

class LoginSuccessState extends LoginState {
  final String? token;
  dynamic user;
  final bool? isLoading;
  

  
  LoginSuccessState({
    this.token,
    this.user,
    this.isLoading,
  });
}

class LoginErrorState extends LoginState {
  final String? error;
  final bool? isLoading;



  LoginErrorState({
    this.error,
    this.isLoading,
  });
  
}
