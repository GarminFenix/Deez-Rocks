import 'package:deez_nuts_build_1/auth.dart';
import 'package:deez_nuts_build_1/myuser.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import flutter_screenutil
import 'landscreen.dart';
import 'screen5.dart';

// screen 4 is the login screen!!!

class Screen4 extends StatefulWidget {
  Screen4({super.key});

  @override
  _Screen4State createState() => _Screen4State();

  //adding this to acces AuthService for testing try..co-pilot suggested.
  static void setAuth(BuildContext context, AuthService mockAuth) {
    final _Screen4State? state =
        context.findAncestorStateOfType<_Screen4State>();
    if (state != null) {
      state.auth = mockAuth;
    }
  }
}

class _Screen4State extends State<Screen4> {
  AuthService auth = AuthService();

  // TEST HOOK: Expose 'auth' for testing only try...co-pilot suggested
  @visibleForTesting
  AuthService getAuthForTesting() => auth;

  final _formKey = GlobalKey<FormState>();

  //adding for test purposes try...co-pilot suggested.
  _Screen4State({AuthService? testAuth}) : auth = testAuth ?? AuthService();

  // text field state
  String email = '';
  String password = '';
  String error = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset:
          false, // Disable automatic adjustment for keyboard
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: SafeArea(
        child: Stack(
          children: [
            // Large background boulder
            Positioned(
              top: -70.h,
              left: -50.w,
              child: Container(
                width: 1.sw + 100.w,
                height: 700.h,
                child: Image.asset(
                  'assets/images/large_back_boulder.png',
                ),
              ),
            ),

            // "Login" text
            Positioned(
              top: 90.h,
              left: 150.w,
              child: Text(
                "Login",
                style: TextStyle(
                  fontFamily: 'KyivTypeTitling',
                  color: const Color.fromARGB(255, 255, 255, 255),
                  fontSize: 48.sp,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.underline,
                  decorationColor: Color.fromARGB(255, 255, 255, 255),
                  decorationThickness: 1.0.sp,
                  shadows: [
                    Shadow(
                      offset: Offset(2.0.w, 2.0.h),
                      blurRadius: 3.0.sp,
                      color: Color.fromARGB(255, 0, 0, 0),
                    ),
                  ],
                ),
              ),
            ),

            // Sign in anonymously button
            Positioned(
              top: 400.h,
              left: 110.w,
              child: ElevatedButton(
                key: Key('loginButton'),
                onPressed: () async {
                  print('login button pressed');

                  dynamic result = await auth.signInAnon();
                  if (result == null) {
                    print('error logging in');
                  } else {
                    print('logged in');
                    print(result.uid);
                    if (context.mounted) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Screen5()),
                      );
                    }
                  }
                },
                child: Text('Login anonymously'),
              ),
            ),

            // updated sign in form
            Positioned(
              top: 210.0.h,
              left: 45.0.w,
              child: SingleChildScrollView(
                child: Container(
                  width: 330.w,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        // Email Input Container
                        Container(
                          width: 330.w,
                          height: 50.h,
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30.r),
                            color: const Color.fromARGB(60, 82, 170, 214),
                            border: Border.all(
                              color: Colors.white,
                            ),
                          ),
                          child: TextFormField(
                            textAlign: TextAlign.center,
                            decoration: InputDecoration(
                              label: Center(
                                child: Text(
                                  'Email',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16.sp,
                                  ),
                                ),
                              ),
                              border: InputBorder.none,
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your email';
                              }
                              return null;
                            },
                            onChanged: (val) {
                              setState(() {
                                email = val;
                              });
                            },
                          ),
                        ),
                        SizedBox(height: 40.h),

                        // Password Input Container
                        Container(
                          width: 330.w,
                          height: 50.h,
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30.r),
                            color: const Color.fromARGB(60, 82, 170, 214),
                            border: Border.all(
                              color: Colors.white,
                            ),
                          ),
                          child: TextFormField(
                            textAlign: TextAlign.center,
                            decoration: InputDecoration(
                              label: Center(
                                child: Text(
                                  'Password',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16.sp,
                                  ),
                                ),
                              ),
                              border: InputBorder.none,
                            ),
                            obscureText: true, // Hides the password text
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your password';
                              } else if (value.length < 6) {
                                return 'Password must be 6+ characters long';
                              }
                              return null;
                            },
                            onChanged: (val) {
                              setState(() {
                                password = val;
                              });
                            },
                          ),
                        ),
                        SizedBox(height: 10.h),

                        // Error Message
                        if (error.isNotEmpty)
                          Text(
                            error,
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 14.sp, // Adjusting font size
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Back boulder, text, and link
            Align(
              alignment: Alignment(-1.25, 1.0),
              child: Stack(
                children: [
                  Image.asset(
                    'assets/images/boulder_link_sc1.png',
                    width: 184.0.w,
                    height: 184.0.h,
                  ),
                  Positioned(
                    top: 75.h,
                    left: 75.w,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LandScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "Back",
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          color: const Color.fromARGB(255, 255, 255, 255),
                          fontSize: 24.sp,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              offset: Offset(2.0.w, 2.0.h),
                              blurRadius: 3.0.sp,
                              color: Color.fromARGB(255, 0, 0, 0),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Login boulder, text, and link
            Align(
              alignment: Alignment(1.0, 1.0),
              child: Stack(
                children: [
                  Image.asset(
                    'assets/images/boulder_link_sc1.png',
                    width: 184.0.w,
                    height: 184.0.h,
                  ),
                  Positioned(
                    top: 75.h,
                    left: 75.w,
                    child: GestureDetector(
                      onTap: () async {
                        // Validate the form when the login boulder is tapped
                        if (_formKey.currentState != null &&
                            _formKey.currentState!.validate()) {
                          print('Form is valid');
                          print('Email: $email');
                          print('Password: $password');

                          // Attempt login
                          dynamic result = await auth
                              .signInWithEmailAndPassword(email, password);
                          if (result == null) {
                            setState(() {
                              error =
                                  'Could not sign in with those credentials';
                            });
                          } else {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Screen5()),
                            );
                          }
                        } else {
                          print('Form is invalid');
                        }
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          color: const Color.fromARGB(255, 255, 255, 255),
                          fontSize: 24.sp,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              offset: Offset(2.0.w, 2.0.h),
                              blurRadius: 3.0.sp,
                              color: Color.fromARGB(255, 0, 0, 0),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
