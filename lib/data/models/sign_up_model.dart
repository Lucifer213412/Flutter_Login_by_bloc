class SignupResponse {
  final int id;
  final String token;

  SignupResponse({
    required this.id,
    required this.token,
  });

  // Factory constructor to create object from JSON
  factory SignupResponse.fromJson(Map<String, dynamic> json) {
    return SignupResponse(
      id: json['id'],
      token: json['token'],
    );
  }

  // Method to convert object back to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'token': token,
    };
  }
}
