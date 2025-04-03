import 'package:deez_nuts_build_1/wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:deez_nuts_build_1/auth.dart';
import 'package:deez_nuts_build_1/myuser.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class ScreenUtilWrapper extends StatelessWidget {
  const ScreenUtilWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(411, 731),
      builder: (context, child) => Wrapper(),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamProvider<MyUser?>.value(
      value: AuthService().theUser,
      initialData: null,
      child: MaterialApp(
        title: 'Deez Rocks',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const ScreenUtilWrapper(),
      ),
    );
  }
}
