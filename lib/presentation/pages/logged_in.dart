import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:login_project_by_bloc/bloc/logics/all_chats_bloc.dart';
import 'package:login_project_by_bloc/bloc/logics/login_bloc.dart';
import 'package:login_project_by_bloc/bloc/states/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_project_by_bloc/presentation/pages/home_screen.dart';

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
    Future<bool?> showBackDialog() {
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
                  // BlocProvider.of<LoginBloc>(context).add();
                },
                child: Text('yes'),
              ),
            ],
          );
        },
      );
    }

    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (!didPop) {
          final bool shouldPop = await showBackDialog() ?? false;
          debugPrint('Dialog returned: $shouldPop');
          if (context.mounted && shouldPop) {
            debugPrint('Popping screen...');
            Navigator.pop(context);
          }
        }
      },
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (context, child) {
          return Scaffold(
            appBar: AppBar(
              actions: [
                IconButton(
                  icon: const Icon(Icons.logout, color: Colors.red),
                  onPressed: () {},
                ),
              ],

              title: const Text('Logged In'),
            ),
            body: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFB2EBF2), Color(0xFF81D4FA)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(16.sp),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(height: 10.h),
                      Text(
                        'Press Button to go to home',
                        style: TextStyle(
                          color: const Color.fromARGB(255, 211, 162, 27),
                          fontSize: 15.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      SizedBox(height: 10.h),

                      /// ✅ Show    reactively
                      ElevatedButton.icon(
                        icon: Icon(Icons.home, size: 22.sp),
                        label: Text(
                          'Log out And Go to Home',
                          style: TextStyle(fontSize: 15.sp),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
                      ),
                      ElevatedButton.icon(
                        icon: Icon(Icons.chat, size: 22.sp),
                        label: Text(
                          'Open chats',
                          style: TextStyle(fontSize: 15.sp),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (newcontext) => BlocProvider.value(
                                value: BlocProvider.of<AllChatsBloc>(context),

                                child: HomeScreen(),
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 10.h),

                      BlocBuilder<LoginBloc, LoginState>(
                        builder: (context, state) {
                          if (state is LoginSuccessState) {
                            return Text(
                              'Your Token is:\n${state.token}',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 107, 87, 30),
                                fontSize: 5.sp,
                              ),
                              textAlign: TextAlign.center,
                            );
                          }
                          return Text(
                            'No Token recieved state is not LOGin success state',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 107, 87, 30),
                              fontSize: 15.sp,
                            ),
                            textAlign: TextAlign.center,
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
    );
  }
}
