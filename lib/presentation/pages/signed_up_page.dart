import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:login_project_by_bloc/bloc/events/sign_up_events.dart';
import 'package:login_project_by_bloc/bloc/logics/sign_up_bloc.dart';
import 'package:login_project_by_bloc/bloc/states/sign_up_states.dart';
import 'package:login_project_by_bloc/presentation/pages/welcome.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignedUpPage extends StatefulWidget {
  const SignedUpPage({super.key});

  @override
  State<SignedUpPage> createState() => _SignedUpPageState();
}


class _SignedUpPageState extends State<SignedUpPage> {
  @override
  void initState() {
    super.initState();
  }
       Future<bool?>_showBackDialog() {
    return  showDialog<bool>(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Are you sure you want to go back?'),
            content: Text('U will be log out'),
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
      canPop: false,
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
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () => '',

          child: ScreenUtilInit(
            designSize: const Size(360, 690),
            builder: (context, child) {
              return Scaffold(
                appBar: AppBar(title: const Text('Logged In')),
                body: Center(
                  child: Padding(
                    padding: EdgeInsets.all(16.sp),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: 30.h),
                        Text(
                          'Press Button to go to home',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 211, 162, 27),
                            fontSize: 25.sp,
                          ),                  textAlign: TextAlign.center,
                        ),

                        SizedBox(height: 20.h),

                        /// ✅ Show token reactively
                        BlocBuilder<SignUpBloc, SignUpBlocState>(
                          builder: (context, state) {
                            return Text(
                              'Your Token is:\n${state.token}',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 107, 87, 30),
                                fontSize: 20.sp,
                              ),
                              textAlign: TextAlign.center,
                            );
                          },
                        ),

                        SizedBox(height: 30.h),

                        ElevatedButton.icon(
                          icon: Icon(Icons.home, size: 28.sp),
                          label: Text(
                            'Log out And Go to Home',
                            style: TextStyle(fontSize: 20.sp),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => WelcomePAge(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
