abstract class LoginEvents {
  final String? email;
  final String? password;

  LoginEvents({this.email, this.password});
}
class LoginButtonPressed extends LoginEvents {
  final String email;
  final String password;
  

  LoginButtonPressed({required this.email, required this.password})
    : super(email: email, password: password);
}
class OnEmailChange extends LoginEvents {
  final String? email;
  final bool isEmailValid = true;

  OnEmailChange({this.email, isEmailValid});
}

class OnPasswordChange extends LoginEvents {
  final String password;
  final bool isPasswordValid = true;

  OnPasswordChange({required this.password, isPasswordValid});
}
