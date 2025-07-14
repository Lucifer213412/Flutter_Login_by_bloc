import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:login_project_by_bloc/bloc/events/login_events.dart';
import 'package:login_project_by_bloc/bloc/logics/login_bloc.dart';
import 'package:login_project_by_bloc/bloc/states/login_state.dart';
import 'package:login_project_by_bloc/presentation/pages/welcome.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoggedinPage extends StatefulWidget {
  const LoggedinPage({super.key});

  @override
  State<LoggedinPage> createState() => _LoggedinPageState();
}

class _LoggedinPageState extends State<LoggedinPage> {
  @override
  void initState() {
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
      Future<bool?> _showBackDialog() {
    return showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Are you sure you want to go back?'),
          content: Text('U will be log out'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: Text('No'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
                BlocProvider.of<LoginBloc>(context).add(OnEmailChange());
              },
              child: Text('yes'),
            ),
          ],
        );
      },
    );
  }

    return PopScope<Object?>(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) {
          final bool shouldPop = await _showBackDialog() ?? false;
          if (context.mounted && shouldPop) {
            // Navigator.pop(context);
          }
        }
      },

      // child: TextButton(
      //   onPressed: () async {
      //     final bool shouldPop = await _showBackDialog() ?? false;
      //     if (context.mounted && shouldPop) {
      //       Navigator.pop(context);
      //     }
      //   },
      // child: GestureDetector(
      //   behavior: HitTestBehavior.translucent,
      //   onTap: () => '',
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
                      ),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 20.h),

                    /// ✅ Show token reactively
                    BlocBuilder<LoginBloc, LoginInitial>(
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
      // ),
      // ),
    );
  }
}
