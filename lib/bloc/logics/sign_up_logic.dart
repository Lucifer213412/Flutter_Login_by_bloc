class SignUpLogic {
  String checkName(String name) {
    if (name.length > 20) {
      return 'Name cant be 20 characters long';
    }else{
    return '';
  }
}

String checkmail(String email) {
  if (email.length > 30) {
    return 'Please enter a valid email';
  }else{
  return '';
}}

String checkPassword(String password) {
  if (password.length > 20) {
    return 'Password must be at less the 20 characters';
  }
  return '';
}

String checkConfirmPassword(String password, String confirmPassword) {
  if (password != confirmPassword) {
    return 'Passwords do not match';
  } else {
    return '';
  }
}

String checkNameAfterSignUp(String userName) {
  if (userName.isEmpty) {
    return 'Name is required';
  } else if (userName.length < 3) {
    return "Name must be at least 3 characters";
  } else if (userName.length > 20) {
    return 'Name cant be 20 characters long';
  } else {
    return '';
  }
}

String checkmailAfterSignUp(String email) {
  if (email.isEmpty) {
    print("Email is required");
    return 'Email is required';
  } else if (email.length < 5 ||
      !email.contains('@') ||
      !email.contains('.') 
      ) {
    return 'Please enter a valid email';
  } else {
    return '';
  }
}

String checkPasswordAfterSignUp(String password) {
  bool isLoading = true;

  if (password.isEmpty) {
    return 'Password is required';
  } else if (password.length < 6) {
    isLoading = false; // Reset loading state
    return "Password must be at least 6 characters";
  } else if (password.length > 20) {
    isLoading = false; // Reset loading state
    return 'Password must be at less than 20 characters';
  } else {
    return '';
  }
}

String checkConfirmPasswordAfterSignUp(
  String password,
  String confirmPassword,
) {
  if (confirmPassword.isEmpty) {
    return 'Confirm Password is required';
  } else if (confirmPassword != password) {
    return 'Passwords do not match';
  } else {
    // If confirm password matches the password

    return '';
  }
}
}