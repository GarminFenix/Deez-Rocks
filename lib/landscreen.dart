import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:deez_nuts_build_1/screen3.dart';
import 'package:deez_nuts_build_1/screen4.dart';
import 'screen2.dart';
import 'screen7.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// THIS IS THE MAIN!!!!!!!!!!!!!!!!!!!!!!

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      // making the layout responsive to different screen sizes etc
      designSize: Size(411, 731),
      builder: (context, child) => MaterialApp(
        title: 'Deez Rocks',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const LandScreen(),
      ),
    );
  }
}

// This is the landing screen (main) and has links to Rules (screen 2), Spools (screen 7),
// Register (screen 3), and Login (screen 4)

class LandScreen extends StatelessWidget {
  const LandScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // background
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        // stack to put all the images into
        children: [
          // Rules boulder, text and link
          Align(
            alignment: Alignment(-2.4, -1.0),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/boulder_link_sc1.png',
                  width: 301.6.w, // w scales to different screen sizes
                  height: 301.6.h, // h scales to different screen sizes
                ),
                Positioned(
                  top: 110.h,
                  left: 125.w,
                  // link to take to screen2 ie Rules page
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Screen2()),
                      );
                    },
                    child: Text(
                      "Rules",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 36.sp, // Use .sp for font size scaling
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
          
          // Spools boulder, text and link
          Align(
            alignment: Alignment(1.5, -1),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/boulder_link_sc1.png',
                  width: 301.6.w,
                  height: 301.6.h,
                ),
                Positioned(
                  top: 110.h,
                  left: 115.w,
                  // link to screen 7 spools
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Screen7()),
                      );
                    },
                    child: Text(
                      "Spools",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 36.sp,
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
          
          // Login boulder, text and link (Login and Register are linked to same screen)
          Align(
            alignment: Alignment(1.5, 1.1),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/boulder_link_sc1.png',
                  width: 301.6.w,
                  height: 301.6.h,
                ),
                Positioned(
                  top: 125.h,
                  left: 125.w,
                  // link to screen 4 login
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Screen4()),
                      );
                    },
                    child: Text(
                      "Login",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 36.sp,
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
          
          // Register boulder, text and link (Login and Register are linked to same screen)
          Align(
            alignment: Alignment(-2.4, 1.1),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/boulder_link_sc1.png',
                  width: 301.6.w,
                  height: 301.6.h,
                ),
                Positioned(
                  top: 125.h,
                  left: 98.w,
                  // link to screen 3 register
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Screen3()),
                      );
                    },
                    child: Text(
                      "Register",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 36.sp,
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
          
          // deez rocks image and text. Need to add animation
          Align(
            alignment: Alignment(0.0, 0.0),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/deez_rocks.png',
                  width: 376.0.w,
                  height: 376.0.h,
                ),
                // inner shadow effect
                Positioned(
                  top: 102.h,
                  left: 112.w,
                  child: Text(
                    " Deez\nRocks",
                    style: TextStyle(
                      fontFamily: 'Mogra',
                      color: const Color.fromRGBO(0, 0, 0, 0.5), // Shadow color
                      fontSize: 64.sp,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
                // main text of inner shadow
                Positioned(
                  top: 100.h,
                  left: 100.w,
                  child: Text(
                    " Deez\nRocks",
                    style: TextStyle(
                      fontFamily: 'Mogra',
                      color: const Color.fromRGBO(240, 17, 17, 1.0),
                      fontSize: 64.sp,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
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
