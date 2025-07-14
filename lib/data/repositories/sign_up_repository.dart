import '../providers/signupservice.dart';
import '../models/sign_up_model.dart';
class SignUpRepository {
  final SignUpPageServices _signUpService;

  SignUpRepository({SignUpPageServices? service})
    : _signUpService = service ?? SignUpPageServices();

  Future<SignupResponse?> register(String email, String pass) {
    return _signUpService.register( email,  pass);
  }
}
