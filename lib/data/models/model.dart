class LoginResponse {
  final String token;

  LoginResponse({required this.token});

  // Factory constructor to create a TokenResponse from JSON
  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(token: json['token']);
  }

  // Method to convert TokenResponse to JSON
  Map<String, dynamic> toJson() {
    return {'token': token};
  }
}
