import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_project_by_bloc/data/providers/loginservice.dart';
import 'package:login_project_by_bloc/bloc/logics/login_bloc.dart';
import 'package:login_project_by_bloc/bloc/states/login_state.dart';
import 'package:login_project_by_bloc/bloc/events/login_events.dart';
import 'package:login_project_by_bloc/presentation/pages/forgot_password_page.dart';
import 'package:login_project_by_bloc/presentation/pages/logged_in.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final LoginPageServices loginPageServices = LoginPageServices();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  void initState() {
    super.initState();
    emailcontroller.clear();
    passwordController.clear();
  }

  @override
  void dispose() {
    emailcontroller.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFB2EBF2), Color(0xFF81D4FA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "Welcome Back 👋",
                      style: TextStyle(
                        fontSize: 32.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple.shade700,
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Center(
                    child: Text(
                      "Login to continue chatting!",
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.grey[800],
                      ),
                    ),
                  ),
                  SizedBox(height: 40.h),

                  // Email Field
                  BlocBuilder<LoginBloc, LoginState>(
                    builder: (context, state) {
                      final emailError = state is OnEmailPassChange
                          ? state.emailError
                          : null;
                      final isEmailValid = state is OnEmailPassChange
                          ? state.isEmailValid
                          : true;
                      return TextField(
                        controller: emailcontroller,
                        onChanged: (value) {
                          context.read<LoginBloc>().add(
                            OnEmailChange(email: value),
                          );
                        },
                        decoration: InputDecoration(
                          labelText: "Email",
                          errorText: isEmailValid ? null : emailError,
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20.h),

                  // Password Field
                  BlocBuilder<LoginBloc, LoginState>(
                    builder: (context, state) {
                      final isPasswordValid = state is OnEmailPassChange
                          ? state.isPasswordValid
                          : true;
                      return TextField(
                        controller: passwordController,
                        obscureText: true,
                        onChanged: (value) {
                          context.read<LoginBloc>().add(
                            OnPasswordChange(password: value),
                          );
                        },
                        decoration: InputDecoration(
                          labelText: "Password",
                          errorText: isPasswordValid ? null : state.passError,
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 30.h),

                  // Login Button
                  BlocConsumer<LoginBloc, LoginState>(
                    listenWhen: (previous, current) {
                      if (previous is! LoginSuccessState &&
                          current is LoginSuccessState) {
                        return true;
                      }
                      if (previous is! LoginErrorState &&
                          current is LoginErrorState) {
                        return true;
                      }

                      return false;
                    },
                    listener: (context, state) {
                      if (state is LoginSuccessState) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: context.read<LoginBloc>(),
                              child: LoggedinPage(),
                            ),
                          ),
                        );
                      }
                      if (state is LoginErrorState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.error ?? 'Login failed'),
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      final isLoading = state is LoginLoadingState;

                      return SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () {
                                  context.read<LoginBloc>().add(
                                    LoginButtonPressed(
                                      email: emailcontroller.text,
                                      password: passwordController.text,
                                    ),
                                  );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            padding: EdgeInsets.symmetric(vertical: 14.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: isLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : Text(
                                  "Login",
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20.h),
                  // Login or authenticte with PHone number
                  BlocConsumer<LoginBloc, LoginState>(
                    listenWhen: (previous, current) {
                      if (previous is! LoginSuccessState &&
                          current is LoginSuccessState) {
                        return true;
                      }
                      if (previous is! LoginErrorState &&
                          current is LoginErrorState) {
                        return true;
                      }

                      return false;
                    },
                    listener: (context, state) {
                      if (state is LoginSuccessState) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: context.read<LoginBloc>(),
                              child: LoggedinPage(),
                            ),
                          ),
                        );
                      }
                      if (state is LoginErrorState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.error ?? 'Login failed'),
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      final isLoading = state is LoginLoadingState;

                      return SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return Dialog(
                                        child: Column(
                                          children: [
                                            Text('Enter number'),
                                            Padding(
                                              padding: const EdgeInsets.all(12),
                                              child: TextField(
                                                decoration: InputDecoration(
                                                  fillColor: Colors.white,
                                                  filled: true,
                                                  border: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.all(
                                                          Radius.circular(15),
                                                        ),
                                                  ),
                                                ),
                                                controller:
                                                    TextEditingController(),
                                              
                                                onChanged: (value) {
                                                    // isLoading =false;
                                                  context.read<LoginBloc>().add(
                                                    OnPhoneNumberChange(
                                                      phoneNumber: value,
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(13),
                                              child: SizedBox(
                                                width: double.infinity,
                                                height: 40.h,
                                                child: ElevatedButton(
                                                  onPressed: (){
                                                  //  final isLoading =false;
                                                  context
                                                      .read<LoginBloc>()
                                                      .add(
                                                        LoginWithPhone(),
                                                      );
                                                      },
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        Colors.deepPurple,
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                          vertical: 14.h,
                                                        ),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            12,
                                                          ),
                                                    ),
                                                  ),
                                                  child: Text(
                                                    'submit',
                                                    style: TextStyle(
                                                      fontSize: 9.sp,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            padding: EdgeInsets.symmetric(vertical: 14.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: isLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : Text(
                                  "Login With Phone Number",
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20.h),

                  if (kIsWeb) ...[],
                  BlocConsumer<LoginBloc, LoginState>(
                    listenWhen: (previous, current) {
                      if (previous is! LoginSuccessState &&
                          current is LoginSuccessState) {
                        return true;
                      }
                      if (previous is! LoginErrorState &&
                          current is LoginErrorState) {
                        return true;
                      }

                      return false;
                    },
                    listener: (context, state) {
                      if (state is LoginSuccessState) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: context.read<LoginBloc>(),
                              child: LoggedinPage(),
                            ),
                          ),
                        );
                      }
                      if (state is LoginErrorState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.error ?? 'Login failed'),
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      final isLoading = state is LoginLoadingState;

                      return SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () {
                                  context.read<LoginBloc>().add(
                                    LoginWithGoogle(),
                                  );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            padding: EdgeInsets.symmetric(vertical: 14.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: isLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : Text(
                                  "Login with Google",
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20.h),

                  // Forgot Password Button
                  Center(
                    child: BlocBuilder<LoginBloc, LoginState>(
                      builder: (context, state) {
                        return TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const ForgotPage(),
                              ),
                            );
                          },
                          child: Text(
                            "Forgot Password?",
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Colors.deepPurple,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
