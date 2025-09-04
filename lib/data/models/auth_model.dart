class AuthResult {
  final bool success;
  final String? uid;
  final String? error;
  final String? message;

  AuthResult({
    this.success = false,
    this.uid,
    this.error,
    this.message,
  });
}
