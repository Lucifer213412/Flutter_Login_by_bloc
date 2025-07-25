import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:login_project_by_bloc/data/models/sign_up_model.dart';

class SignUpPageServices {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://reqres.in/api",
      headers: {
        'Content-Type': 'application/json',
        'x-api-key': ' reqres-free-v1',
      },
    ),
  );
  final String baseUrl = "https://reqres.in/api";
  final String registerUrl = "/register";
  Future<SignupResponse?> register(String email, String password) async {
    try {
      final response = await _dio.post(
        "/register",
        data: {"email": email, "password": password},
      );
      debugPrint("Registration success: ${response.data}");
      return SignupResponse.fromJson(response.data);
    } on DioException catch (e) {
      debugPrint(e.toString());
      return null;
    }
  }
}
