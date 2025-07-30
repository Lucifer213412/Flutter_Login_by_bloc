import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:login_project_by_bloc/bloc/logics/sign_up_bloc.dart';
import 'package:login_project_by_bloc/presentation/pages/log_in.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_project_by_bloc/presentation/pages/sign_up.dart';

class WelcomePAge extends StatelessWidget {
  const WelcomePAge({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome')),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 40),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFB2EBF2), Color(0xFF81D4FA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          
            children: [
              Text(
                'Welcome to our app',
                style: TextStyle(fontSize: 20.sp, color: Colors.blueGrey),
              ),
          
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                
                  child: Text(
                    'Login',
                    style: TextStyle(fontSize: 18.sp, color: Colors.white),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (newcontext) => BlocProvider.value(
                          value: BlocProvider.of<SignUpBloc>(context),
                          child: SignUpPage(),
                        ),
                      ),
                    );
                  },
                
                  child: Text(
                    'Sign Up',
                    style: TextStyle(fontSize: 18.sp, color: Colors.white),
                  ),
                ),
              ),
              // InkWell(
              //   onTap: () {
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(builder: (context) => const ForgotPage()),
              //     );
              //   },
          
              //   child: Container(
              //     height: 40.h,
              //     width: 220.w,
              //     decoration: BoxDecoration(
              //       color: const Color.fromARGB(255, 206, 72, 72),
              //       borderRadius: BorderRadius.circular(40),
              //     ),
              //     child: Center(
              //       child: Text(
              //         'Forgot Password',
              //         style: TextStyle(fontSize: 23.h),
              //       ),
              //     ),
              //   ),
              // ),
              SizedBox(height: 60.h),
            ],
          ),
        ),
      ),
    );
  }
}
