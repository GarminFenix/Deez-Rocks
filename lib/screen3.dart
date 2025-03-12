import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import flutter_screenutil
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'landscreen.dart';
import 'screen5.dart';

// screen 3 is the register screen!!!

class Screen3 extends StatefulWidget {
  Screen3({super.key});

  @override
  _Screen3State createState() => _Screen3State();
}

class _Screen3State extends State<Screen3> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // firebase logic for sign up form
  Future<UserCredential?> _signUp() async {
    if (_formKey.currentState!.validate()) {
      try {
        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
          email: _emailController.text,
          password: _passwordController.text,
        );

        // Store the user information in Firestore
        await FirebaseFirestore.instance
            .collection('users')
            .doc(userCredential.user!.uid)
            .set({
          'email': _emailController.text,
        });

        return userCredential;
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          print('The password provided is too weak.');
        } else if (e.code == 'email-already-in-use') {
          print('The account already exists for that email.');
        }
      } catch (e) {
        print(e);
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [
          
          // Large background boulder
          Positioned(
            top: -50.h,
            left: -50.w,
            child: Container(
              width: 1.sw + 100.w, 
              height: 700.h,
              child: Image.asset(
                'assets/images/large_back_boulder.png',
                
              ),
            ),
          ),


          // "Register" text
          Positioned(
            top: 140.h,
            left: 160.w,
            child: Text(
              "Register",
              style: TextStyle(
                fontFamily: 'KyivTypeTitling',
                color: const Color.fromARGB(255, 255, 255, 255),
                fontSize: 48.sp,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationColor: Color.fromARGB(255, 255, 255, 255),
                decorationThickness: 1.0.sp,
                // drop shadow effect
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

          // Sign-up form 
          Align(
            alignment: Alignment(1.0, -0.8),
            child: Container(
              width: 400.w,
              height: 400.h,
              padding: EdgeInsets.all(16.0.w),
              child: Form(
                key: _formKey,
                child: Column(
                  children: <Widget>[
                    TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        labelText: 'Email',
                        labelStyle: TextStyle(fontSize: 16.sp),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        return null;
                      },
                    ),
                    TextFormField(
                      controller: _passwordController,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        labelStyle: TextStyle(fontSize: 16.sp),
                      ),
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20.h),
                    ElevatedButton(
                      onPressed: () async {
                        UserCredential? userCredential = await _signUp();
                        if (userCredential != null && mounted) {
                          print("Navigating to screen5"); // error checking
                          // Navigate to home screen, screen 5
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Screen5()),
                          );
                        }
                      },
                      child: Text('Sign Up', style: TextStyle(fontSize: 16.sp)),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Back boulder, text and link
          Positioned(
            bottom: -20.h,
            left: 100.w,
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
                  // link to take to back to main/ LandScreen
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const LandScreen()),
                      );
                    },
                    child: Text(
                      "Back",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        // drop shadow effect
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
    );
  }
}
