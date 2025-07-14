import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ForgotPage extends StatefulWidget {
  const ForgotPage({super.key});

  @override
  State<ForgotPage> createState() => _ForgotPageState();
}

class _ForgotPageState extends State<ForgotPage> {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
       return Scaffold(
          appBar: AppBar(title: const Text('Welcome')),
          body: Center(
            child: Padding(
              padding:  EdgeInsets.all(16.sp),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              
                children: [
                   Text(
                    'Enter Old Password to confirm',
                    style: TextStyle(fontSize: 30.sp, color: Colors.blueGrey),
                  ),
                  SizedBox(height: 23),

                  SizedBox(
                    height: 40.sp,
                    child: TextField(
                        textInputAction: TextInputAction.next,

                        style: TextStyle(color: Colors.black),

                      decoration: InputDecoration(
                        labelText: 'Old Passward',
                        border: OutlineInputBorder(),
                        
                      ),
                        selectionHeightStyle: BoxHeightStyle.tight
                    
                    ),
                  ),
                  SizedBox(height: 23),

                  SizedBox(
                    height: 40.sp,
                    child: TextField(
                        textInputAction: TextInputAction.next,

                        style: TextStyle(color: Colors.black),

                      decoration: InputDecoration(
                        labelText: 'New Password',
                        border: OutlineInputBorder(),
                        
                      ),
                        selectionHeightStyle: BoxHeightStyle.tight,
                        obscureText: true,
                    
                    ),
                  ),
                  SizedBox(height: 23),

                  SizedBox(
                    height: 40.sp,
                    child: TextField(
                        textInputAction: TextInputAction.next,

                        style: TextStyle(color: Colors.black),

                      decoration: InputDecoration(
                        labelText: 'Renter New Password',
                        border: OutlineInputBorder(),
                      ),
                        selectionHeightStyle: BoxHeightStyle.tight,
                        obscureText: true,

                    
                    ),
                  ),
                  SizedBox(height: 23),
              
                  Container(
                    height: 40.h,   
                    width: 240.w,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 206, 72, 72),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Center(
                      child: Text('Change Password', style: TextStyle(fontSize: 23.h)),
                    ),
                  ),
                 
              
                  SizedBox(height: 40),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
