import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:login_project_by_bloc/bloc/logics/login_bloc.dart';
import 'package:login_project_by_bloc/bloc/states/sign_up_states.dart';
import 'package:login_project_by_bloc/presentation/pages/log_in.dart';

import '../../bloc/events/sign_up_events.dart';
import '../../bloc/logics/sign_up_bloc.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    BlocProvider.of<SignUpBloc>(context).add(InitialSignUpEvent());
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<bool?> _showBackDialog() {
    return showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Are you sure you want to go back?'),
          content: Text('think again'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: Text('No'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
                BlocProvider.of<SignUpBloc>(context).add(OnEmailChange());
              },
              child: Text('yes'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) {
          return;
        }
        final bool shouldPop = await _showBackDialog() ?? false;
        if (context.mounted && shouldPop) {
          Navigator.pop(context);
        }
      },
      child: TextButton(
        onPressed: () async {
          final bool shouldPop = await _showBackDialog() ?? false;
          if (context.mounted && shouldPop) {
            Navigator.pop(context);
          }
        },
        child: Scaffold(
          appBar: AppBar(title: const Text('SignUp To Enjoy The Chatting')),
          body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFB2EBF2), Color(0xFF81D4FA)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
        
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: 598.h),
        
                child: Padding(
                  padding: EdgeInsets.all(16.sp),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    // mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        'Enter Details to Sign Up',
                        style: TextStyle(
                          fontSize: 24.sp,
                          color: Colors.blueGrey,
                        ),
                      ),
                      const SizedBox(height: 20),
                      // username TextField
                      BlocBuilder<SignUpBloc, SignUpBlocState>(
                        builder: (context, state) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
        
                            child: TextField(
                              onChanged: (value) {
                                BlocProvider.of<SignUpBloc>(
                                  context,
                                ).add(OnUserNameChange(userName: value));
                              },
                              textInputAction: TextInputAction.next,
        
                              style: TextStyle(color: Colors.black),
        
                              controller: nameController,
                              decoration: InputDecoration(
                                errorText:
                                    state.userNameError.toString().isEmpty
                                    ? null
                                    : state.userNameError,
                                labelText: 'UserName',
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  borderSide: BorderSide.none,
                                ),
                                labelStyle: TextStyle(color: Colors.black),
                              ),
                              selectionHeightStyle: BoxHeightStyle.tight,
                            ),
                          );
                        },
                      ),
                      //email textfield
                      const SizedBox(height: 20),
                      BlocBuilder<SignUpBloc, SignUpBlocState>(
                        builder: (context, state) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
        
                            child: TextField(
                              onChanged: (value) {
                                BlocProvider.of<SignUpBloc>(
                                  context,
                                ).add(OnEmailChange(email: value));
                              },
                              textInputAction: TextInputAction.next,
                              style: TextStyle(color: Colors.black),
        
                              controller: emailController,
                              decoration: InputDecoration(
                                errorText:
                                    state.emailError.toString().isEmpty
                                    ? null
                                    : state.emailError,
                                labelText: 'Email',
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  borderSide: BorderSide.none,
                                ),
                                labelStyle: TextStyle(color: Colors.black),
                              ),
                            ),
                          );
                        },
                      ),
                      //password textfield
                      const SizedBox(height: 20),
                      BlocBuilder<SignUpBloc, SignUpBlocState>(
                        builder: (context, state) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextField(
                              onChanged: (value) {
                                BlocProvider.of<SignUpBloc>(
                                  context,
                                ).add(OnPasswordChange(password: value));
                                BlocProvider.of<SignUpBloc>(
                                  context,
                                ).add(OnPasswordChange2(password: value));
                              },
                              style: TextStyle(color: Colors.black),
        
                              controller: passwordController,
                              decoration: InputDecoration(
                                errorText:
                                    state.passwordError.toString().isEmpty
                                    ? null
                                    : state.passwordError,
                                labelText: 'Password',
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  borderSide: BorderSide.none,
                                ),
                                labelStyle: TextStyle(color: Colors.black),
                              ),
                              obscureText: true,
                            ),
                          );
                        },
                      ),
        
                      const SizedBox(height: 20),
                      BlocBuilder<SignUpBloc, SignUpBlocState>(
                        builder: (context, state) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
        
                            child: TextField(
                              onChanged: (value) {
                                BlocProvider.of<SignUpBloc>(context).add(
                                  OnConfirmPasswordChange(
                                    confirmPassword: value,
                                  ),
                                );
                                BlocProvider.of<SignUpBloc>(context).add(
                                  OnConfirmPasswordChange2(
                                    confirmPassword: value,
                                  ),
                                );
                              },
                              textInputAction: TextInputAction.next,
        
                              style: TextStyle(color: Colors.black),
        
                              controller: confirmPasswordController,
                              decoration: InputDecoration(
                                errorText:
                                    state.confirmPasswordError
                                        .toString()
                                        .isEmpty
                                    ? null
                                    : state.confirmPasswordError,
                                labelText: 'ConfirmPassword',
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  borderSide: BorderSide.none,
                                ),
                                labelStyle: TextStyle(color: Colors.black),
                              ),
                              obscureText: true,
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      BlocConsumer<SignUpBloc, SignUpBlocState>(
                        listenWhen: (previous, current) {
                          if (previous.token != current.token &&
                              current.token != null &&
                              current.token!.isNotEmpty) {
                            print("token=true");
                            return true;
                          }
                          if (previous.error != current.error &&
                              current.error != null &&
                              current.error!.isNotEmpty) {
                            print('error=true');
                            return true;
                          }
                          return false;
                        },
                        listener: (context, state) {
                          if (state.token != null &&
                              state.token!.isNotEmpty) {
                            print('error2');
        
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (newcontext) => BlocProvider.value(
                                  value: BlocProvider.of<LoginBloc>(
                                    context,
                                  ),
                                  child: LoginPage(),
                                ),
                              ),
                            );
                          }
                          // if (state.error != null &&
                          //     state.error!.isNotEmpty) {
                          //   print('error1');
                          //   ScaffoldMessenger.of(context).showSnackBar(
                          //     SnackBar(
                          //       content: Text(state.error.toString()),
                          //     ),
                          //   );
                          // }
                        },
                        builder: (context, state) {
                          return ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepPurple,
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () async {
                              BlocProvider.of<SignUpBloc>(
                                context,
                              ).add(OnButtonPress());
                              if (state.error != null &&
                                  state.error!.isNotEmpty) {
                                print('error1');
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    duration: Duration(seconds: 2),
                                    dismissDirection:
                                        DismissDirection.vertical,
                                    behavior: SnackBarBehavior.floating,
                                    content: Text(state.error.toString()),
                                  ),
                                );
                              }
                            },
                            child: state.isLoading
                                ? CircularProgressIndicator()
                                : Center(
                                      child: Text(
                                        'Sign Up',
                                        style: TextStyle(
                                    fontSize: 18.sp,
                                    color: Colors.white,
                                  ),
                                      ),
                                    ),
                                  
                          );
                        },
                      ),
                      SizedBox(height: 40.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
