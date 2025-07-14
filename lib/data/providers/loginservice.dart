import 'package:dio/dio.dart';
import 'package:login_project_by_bloc/data/models/model.dart';

class LoginPageServices {
  final Dio _dio = Dio();

  static const String _baseUrl = 'https://reqres.in/api';
  static const String _loginUrl = '$_baseUrl/login';
  //-----------------------------------------//
  Future<LoginResponse?> login(
     String email,
     String password,
  ) async {
    try {
      Response response;
      response = await _dio.post(
        _loginUrl,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'x-api-key': 'reqres-free-v1',
          },
        ),
        data: {'email': email, 'password': password},
      );

      return LoginResponse.fromJson(response.data);
    } catch (e) {
      return null;
    }
  }
}
