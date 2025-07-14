abstract class LoginState {}

class OnEmailChang extends LoginInitial {
  @override
  final String? email;
  @override
  final bool isEmailValid;
  OnEmailChang({required this.email, required this.isEmailValid}):super(email: email,isEmailValid: isEmailValid);
}

class OnPasswordChang extends LoginInitial {
  @override
  final String password;
  final bool isPasswordValid;
  OnPasswordChang({required this.password, required this.isPasswordValid});
}
class LoginInitial extends LoginState {
  final String? email;
  final String? password;
  final bool isLoading;
  final String? emailError;
  final String? passError;
  final bool isEmailValid;
  final bool isPasswordValid;
  dynamic response;
  final String? token;
  final String? error;

  LoginInitial({
    this.email,
    this.password,
    this.isLoading = false,
    this.isEmailValid = true,
    this.isPasswordValid = true,
    this.emailError,
    this.passError,
    this.response,
    this.token,
    this.error
  });

}
class LoginLoadingState extends LoginInitial {
   String? email;
   String? password;
  LoginLoadingState({this.email, this.password, });
  // : assert(email != null || password != null, 'Email or password must be provided');
}
class LoginSuccessState extends LoginInitial{
  final String? email;
  final String? password;
  final bool? isloading;
  dynamic response;

  
  LoginSuccessState({this.email,this.password,this.isloading,this.response});
}
class LoginErrorState extends LoginInitial{
  final String? email;
  final String? password;
  final bool? isloading;
  dynamic response;

  LoginErrorState({this.email,this.password,this.isloading,this.response});
}


