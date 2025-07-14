import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:login_project_by_bloc/bloc/states/sign_up_states.dart';
import 'package:login_project_by_bloc/presentation/pages/signed_up_page.dart';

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
    BlocProvider.of<SignUpBloc>(context).add(OnEmailChange());
    BlocProvider.of<SignUpBloc>(context).add(OnConfirmPasswordChange());
    BlocProvider.of<SignUpBloc>(context).add(OnUserNameChange());
    BlocProvider.of<SignUpBloc>(context).add(OnPasswordChange());
  }

  @override
  void dispose() {
    super.dispose();
    BlocProvider.of<SignUpBloc>(context).add(OnEmailChange());
    BlocProvider.of<SignUpBloc>(context).add(OnConfirmPasswordChange());
    BlocProvider.of<SignUpBloc>(context).add(OnUserNameChange());
    BlocProvider.of<SignUpBloc>(context).add(OnPasswordChange());
  }
     Future<bool?>_showBackDialog() {
    return  showDialog<bool>(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Are you sure you want to go back?'),
            content: Text('think again'),
            actions:<Widget> [
              TextButton(
                onPressed: () {
                  Navigator.pop(context,false);
                },
                child: Text('No'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context,true);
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
        child: ScreenUtilInit(
          designSize: const Size(360, 690),
          builder: (context, child) {
            // bool shouldScroll = ScreenUtil().screenHeight < 330.h;
            return Scaffold(
              appBar: AppBar(title: const Text('Welcome')),
              body: SingleChildScrollView(
                physics:
                    //  shouldScroll
                    // ?
                    BouncingScrollPhysics(),
                // : NeverScrollableScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: 330),
                  // shouldScroll?430.h:ScreenUtil()
                  // .screenHeight),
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
                        // Email TextField
                        BlocBuilder<SignUpBloc, SignUpBlocState>(
                          builder: (context, state) {
                            return SizedBox(
                              height: 50.sp,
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
                                  labelStyle: TextStyle(color: Colors.black),
                                  border: OutlineInputBorder(),
                                ),
                                selectionHeightStyle: BoxHeightStyle.tight,
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 20),
                        BlocBuilder<SignUpBloc, SignUpBlocState>(
                          builder: (context, state) {
                            return SizedBox(
                              height: 50.sp,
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
                                  errorText: state.emailError.toString().isEmpty
                                      ? null
                                      : state.emailError,
                                  labelText: 'Email',
                                  labelStyle: TextStyle(color: Colors.black),
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 20),
                        BlocBuilder<SignUpBloc, SignUpBlocState>(
                          builder: (context, state) {
                            return SizedBox(
                              height: 50.sp,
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
                                  labelStyle: TextStyle(color: Colors.black),
                                  border: OutlineInputBorder(),
                                ),
                                obscureText: true,
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 20),
                        BlocBuilder<SignUpBloc, SignUpBlocState>(
                          builder: (context, state) {
                            return SizedBox(
                              height: 50.sp,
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
                                  labelStyle: TextStyle(color: Colors.black),
                                  border: OutlineInputBorder(),
                                ),
                                obscureText: true,
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 20),
                        BlocConsumer<SignUpBloc, SignUpBlocState>(
                          listener: (context, state) {
                            if (state.token != null &&
                                state.token!.isNotEmpty) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (newcontext) => BlocProvider.value(
                                    value: BlocProvider.of<SignUpBloc>(context),
                                    child: SignedUpPage(),
                                  ),
                                ),
                              );
                            }
                            if (state.error != null &&
                                state.error!.isNotEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(state.error.toString())),
                              );
                            }
                          },
                          builder: (context, state) {
                            return InkWell(
                              onTap: () async {
                                BlocProvider.of<SignUpBloc>(
                                  context,
                                ).add(OnButtonPress());
                                print('state in token ${state.token}');

                                // Future.delayed(Duration(seconds: 5));
                              },
                              child: state.isLoading
                                  ? CircularProgressIndicator()
                                  : Container(
                                      height: 40.h,
                                      width: 120.w,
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
                                          'Sign Up',
                                          style: TextStyle(
                                            fontSize: 20.h,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
