import 'dart:ui';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter/material.dart';
import 'package:login_project_by_bloc/data/providers/loginservice.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
  @override
  void initState() {
    // BlocProvider.of<LoginBloc>(context).add(OnEmailChange());
    super.initState();
    debugPrint('oninitstate');
    debugPrint('oninitstate2');
  }

  final LoginPageServices loginPageServices = LoginPageServices();

  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).unfocus(); // Dismiss the keyboard
      },
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (context, child) {
          return Scaffold(
            resizeToAvoidBottomInset: true,
            appBar: AppBar(title: const Text('Welcome')),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.all(16.sp),
                    child: Column(
                      children: [
                        SizedBox(height: 25),
                        Text(
                          'Enter Email And Password to Login',
                          style: TextStyle(
                            fontSize: 24.sp,
                            color: Colors.blueGrey,
                          ),
                        ),
                        const SizedBox(height: 20),
                        BlocBuilder<LoginBloc, LoginState>(
                          builder: (context, state) {
                            final emailError = state is OnEmailPassChange
                                ? state.emailError
                                : null;
                            final isEmailValid = state is OnEmailPassChange
                                ? state.isEmailValid
                                : true;
                            return SizedBox(
                              height: 50.sp,
                              child: TextField(
                                controller: emailcontroller,
                                onChanged: (value) {
                                  BlocProvider.of<LoginBloc>(
                                    context,
                                  ).add(OnEmailChange(email: value));
                                },
                                style: TextStyle(color: Colors.black),
                                decoration: InputDecoration(
                                  errorText: (isEmailValid)
                                      ? null
                                      : (emailError),
                                  labelText: 'Email',
                                  labelStyle: TextStyle(color: Colors.black),

                                  border: OutlineInputBorder(),
                                ),
                                textInputAction: TextInputAction.next,

                                selectionHeightStyle: BoxHeightStyle.tight,
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 20),
                        BlocBuilder<LoginBloc, LoginState>(
                          builder: (context, state) {
                            final isPasswordValid = state is OnEmailPassChange
                                ? state.isPasswordValid
                                : true;
                            return SizedBox(
                              height: 50.sp,
                              child: TextField(
                                controller: passwordController,
                                onChanged: (value) {
                                  BlocProvider.of<LoginBloc>(
                                    context,
                                  ).add(OnPasswordChange(password: value));
                                },

                                style: TextStyle(color: Colors.black),
                                textInputAction: TextInputAction.done,

                                decoration: InputDecoration(
                                  errorText: isPasswordValid
                                      ? null
                                      : state.passError,
                                  labelText: 'Password',
                                  labelStyle: TextStyle(color: Colors.black),
                                  border: OutlineInputBorder(),
                                ),
                                obscureText: true,
                                selectionHeightStyle: BoxHeightStyle.tight,
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 20),

                        //---------signin_button------------------//
                        BlocConsumer<LoginBloc, LoginState>(
                          listener: (context, state) {
                            if (state is LoginSuccessState) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (newcontext) => BlocProvider.value(
                                    value: BlocProvider.of<LoginBloc>(context),
                                    child: LoggedinPage(),
                                  ),
                                ),
                              );
                            }
                            if (state is LoginErrorState) {
                              if (state.error != null &&
                                  state.error!.isNotEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(state.error.toString()),
                                  ),
                                );
                              }
                            }
                          },
                          builder: (context, state) {
                              final isLoading =state is LoginLoadingState? state.isLoading : false;
                            return InkWell(
                              child: isLoading!
                                  ? const CircularProgressIndicator()
                                  : Container(
                                      height: 40.h,
                                      width: 90.w,
                                      decoration: BoxDecoration(
                                        color: const Color.fromARGB(
                                          255,
                                          206,
                                          72,
                                          72,
                                        ),
                                        borderRadius: BorderRadius.circular(40),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'Login',
                                          style: TextStyle(fontSize: 23.h),
                                        ),
                                      ),
                                    ),

                              onTap: () {
                                context.read<LoginBloc>().add(
                                  LoginButtonPressed(
                                    email: emailcontroller.text,
                                    password: passwordController.text,
                                  ),
                                );
                              },
                            );
                          },
                        ),
                        const SizedBox(height: 20),

                        //---------forgot_pass------------------//
                        BlocBuilder<LoginBloc, LoginState>(
                          builder: (context, state) => InkWell(
                            child: state is LoginLoadingState
                                ? Container()
                                : Container(
                                    height: 40.h,
                                    width: 220.w,
                                    decoration: BoxDecoration(
                                      color: const Color.fromARGB(
                                        255,
                                        206,
                                        72,
                                        72,
                                      ),
                                      borderRadius: BorderRadius.circular(40),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Forgot Password',
                                        style: TextStyle(fontSize: 23.h),
                                      ),
                                    ),
                                  ),

                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ForgotPage(),
                                ),
                              );
                            },
                          ),
                        ),

                        SizedBox(height: 60),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
