class SignUpEvents {
  final String? email;
  final String? password;
  final String? confirmPassword;
  final String? userName;
  SignUpEvents({
    this.email,
    this.password,
    this.confirmPassword,
    this.userName,
    
  });
}

class OnConfirmPasswordChange extends SignUpEvents {
  @override
  final String? confirmPassword;
  
  OnConfirmPasswordChange({this.confirmPassword}):super(confirmPassword: confirmPassword);
}
class OnConfirmPasswordChange2 extends SignUpEvents {
  final String? confirmPassword;
  OnConfirmPasswordChange2({this.confirmPassword}):super(confirmPassword: confirmPassword);
}

class OnPasswordChange extends SignUpEvents {
  OnPasswordChange({super.password});
}
class OnPasswordChange2 extends SignUpEvents {
  OnPasswordChange2({super.password});
}

class OnEmailChange extends SignUpEvents {
  final String? email;
  OnEmailChange({this.email}):super(email: email);
}

class OnUserNameChange extends SignUpEvents {
  final String? userName;
  OnUserNameChange({this.userName}):super(userName: userName);
}
class OnButtonPress extends SignUpEvents{
  OnButtonPress({super.password,super.email,super.confirmPassword,super.userName});
}