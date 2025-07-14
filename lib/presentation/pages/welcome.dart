import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:login_project_by_bloc/bloc/logics/sign_up_bloc.dart';
import 'package:login_project_by_bloc/presentation/pages/log_in.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_project_by_bloc/presentation/pages/sign_up.dart';




class WelcomePAge extends StatelessWidget {
 const WelcomePAge({super.key});

  @override
  Widget build(BuildContext context) 
  
  {
    ScreenUtil.init(context,designSize: const Size(360, 690));
    // ScreenUtil.enableScale(enableWH: () =>true, enableText: () => true);
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          children: [
            Text(
              'Welcome to our app',
              style: TextStyle(fontSize:20.sp, color: Colors.blueGrey),
            ),
            Container(
              height: 40.h,
              width: 100.w,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 206, 72, 72),
                borderRadius: BorderRadius.circular(40),
              ),
              child: InkWell(
                child: Center(
                  child: Text('Login', style: TextStyle(fontSize: 23.h)),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
              ),
            ),
            InkWell(
              child: Container(
                height: 40.h,
                width: 100.w,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 206, 72, 72),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Center(
                  child: Text('Signup', style: TextStyle(fontSize:23.h)),
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (newcontext) =>  BlocProvider.value(
                    value:BlocProvider.of<SignUpBloc>(context),
                  child: SignUpPage())),
                );
              },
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
    );
  }
}
