import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:login_project_by_bloc/bloc/logics/all_chats_bloc.dart';
import 'package:login_project_by_bloc/bloc/logics/sign_up_bloc.dart';
import 'package:login_project_by_bloc/presentation/pages/welcome.dart';
import 'bloc/logics/login_bloc.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<SignUpBloc>(
          create: (BuildContext context) => SignUpBloc(),
        ),
        BlocProvider<LoginBloc>(create: (BuildContext context) => LoginBloc()),
        BlocProvider<AllChatsBloc>(
          create: (BuildContext context) => AllChatsBloc(),
        ),
      ],
      child: MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(350,690),
      
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: MultiBlocProvider(
            providers: [
              BlocProvider<SignUpBloc>.value(value: context.read<SignUpBloc>()),
              BlocProvider<LoginBloc>.value(value: context.read<LoginBloc>()),
              BlocProvider<AllChatsBloc>.value(
                value: context.read<AllChatsBloc>(),
              ),
            ],
            // child: LoginPage(),
            child: WelcomePAge(),
          ),
        ),
      ),
    );
  }
}
