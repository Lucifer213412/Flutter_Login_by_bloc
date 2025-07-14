import 'package:login_project_by_bloc/data/providers/loginservice.dart';
import 'package:login_project_by_bloc/data/models/model.dart';

class LoginRepository {
  final LoginPageServices _loginService;

  LoginRepository({LoginPageServices? service})
    : _loginService = service ?? LoginPageServices();

  Future<LoginResponse?> login(String email, String pass) {
    return _loginService.login( email,  pass);
  }
}
