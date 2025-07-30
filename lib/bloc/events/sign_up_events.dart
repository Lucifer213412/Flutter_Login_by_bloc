class SignUpEvents {}

class InitialSignUpEvent extends SignUpEvents {
  final String email;
  final String password;
  final String name;
  final String emailError;
  final String passwordError;
  final String nameError;
  final String confirmPassword;
  final String confirmPasswordError;
  InitialSignUpEvent({
    this.email = '',
    this.password = '',
    this.name = '',
    this.emailError = '',
    this.passwordError = '',
    this.nameError = '',
    this.confirmPassword='',
    this.confirmPasswordError='',
  });
}

class OnConfirmPasswordChange extends SignUpEvents {
  final String? confirmPassword;

  OnConfirmPasswordChange({this.confirmPassword});
}

class OnConfirmPasswordChange2 extends SignUpEvents {
  final String? confirmPassword;
  OnConfirmPasswordChange2({this.confirmPassword});
}

class OnPasswordChange extends SignUpEvents {
  final String? password;

  OnPasswordChange({this.password});
}

class OnPasswordChange2 extends SignUpEvents {
  final String? password;
  OnPasswordChange2({this.password});
}

class OnEmailChange extends SignUpEvents {
  final String? email;
  OnEmailChange({this.email});
}

class OnUserNameChange extends SignUpEvents {
  final String? userName;
  OnUserNameChange({this.userName});
}

class OnButtonPress extends SignUpEvents {
  final String? password;
  final String? email;
  final String? confirmPassword;
  final String? userName;
  OnButtonPress({
    this.password,
    this.email,
    this.confirmPassword,
    this.userName,
  });
}
