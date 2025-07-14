import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_project_by_bloc/bloc/logics/sign_up_bloc.dart';
import 'package:login_project_by_bloc/presentation/pages/welcome.dart';
import 'bloc/logics/login_bloc.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';

  Future<void> main() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();

    // Ideal time to initialize
    await FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
    runApp(
      BlocProvider(
        create: (_) => SignUpBloc(),
        child: BlocProvider(create: (_) => LoginBloc(), child: MainApp()),
      ),
    );
  }
  //...
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: BlocProvider.value(
          value: BlocProvider.of<LoginBloc>(context),
          child: WelcomePAge(),
        ),
      ),
    );
  }
}
