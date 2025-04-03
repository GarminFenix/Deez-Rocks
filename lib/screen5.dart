import 'package:deez_nuts_build_1/landscreen.dart';
import 'package:deez_nuts_build_1/screen7.dart';
import 'package:flutter/material.dart';
import 'screen2.dart';
import 'package:deez_nuts_build_1/auth.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:deez_nuts_build_1/game_components/game_count_down.dart';
import 'package:deez_nuts_build_1/game_components/rock_dollars.dart';

//Player home page

class Screen5 extends StatelessWidget {
  const Screen5({super.key});

  @override
  Widget build(BuildContext context) {
    int rockDollarTotal = 30;

    print('building screen5');
    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [
          // Rock dollar currency widget
          RockDollarsTotal(rockDollarTotal: rockDollarTotal),
          // Large background boulder
          Align(
            alignment: Alignment(1.0, -0.8),
            child: SizedBox(
              width: 482.w,
              height: 785.h,
              child: Image.asset(
                'assets/images/large_back_boulder.png',
                fit: BoxFit.contain,
              ),
            ),
          ),

          // Container for the home text
          Align(
            alignment: Alignment(0.0, -0.77),
            child: Container(
              width: 430.w,
              height: 125.h,
              alignment: Alignment.center,
              margin: EdgeInsets.all(15.w),
              decoration: BoxDecoration(
                color: const Color(0xFFD9D9D9),
                borderRadius: BorderRadius.circular(12.r), // Adjusted for ScreenUtil
              ),
              child: Text(
                'Home',
                style: TextStyle(
                  fontFamily: 'KyivTypeTitling',
                  color: const Color(0xFF000000),
                  fontSize: 36.sp, // Adjusted for ScreenUtil
                  decoration: TextDecoration.underline,
                  decorationThickness: 1.0,
                ),
              ),
            ),
          ),

          // Log out button
          Positioned(
            top: 25.h,
            left: 300.w,
            child: TextButton.icon(
              icon: Icon(
                Icons.person,
                size: 24.sp, // Adjusted for ScreenUtil
              ),
              onPressed: () async {
                print('logout button pressed');
                await AuthService().signOut();
                if (context.mounted) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LandScreen()),
                  );
                }
              },
              label: Text(
                'logout',
                style: TextStyle(fontSize: 16.sp), // Adjusted for ScreenUtil
              ),
            ),
          ),

          // Forfeit text containers
          Align(
            alignment: Alignment(-1.0, 0.4),
            child: SizedBox(
              height: 400.h,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Container(
                      width: 80.w,
                      height: 37.h,
                      margin: EdgeInsets.all(30.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(
                            10.r), // Adjusted for ScreenUtil
                      ),
                      child: Text(
                        'Forfeit 1',
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          fontSize: 16.sp, // Adjusted for ScreenUtil
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    child: Container(
                      width: 80.w,
                      height: 37.h,
                      margin: EdgeInsets.all(30.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(
                            10.r), // Adjusted for ScreenUtil
                      ),
                      child: Text(
                        'Forfeit 2',
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          fontSize: 16.sp, // Adjusted for ScreenUtil
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    child: Container(
                      width: 80.w,
                      height: 37.h,
                      margin: EdgeInsets.all(30.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(
                            10.r), // Adjusted for ScreenUtil
                      ),
                      child: Text(
                        'Forfeit 3',
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          fontSize: 16.sp, // Adjusted for ScreenUtil
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Editable forfeit containers
          Align(
            alignment: Alignment(0.9, 0.0),
            child: SizedBox(
              height: 400.h,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Container(
                      width: 172.w,
                      height: 61.h,
                      margin: EdgeInsets.all(20.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(
                            10.r), // Adjusted for ScreenUtil
                      ),
                      child: Text(
                        'Profile',
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          fontSize: 16.sp, // Adjusted for ScreenUtil
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    child: Container(
                      width: 172.w,
                      height: 61.h,
                      margin: EdgeInsets.all(20.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(
                            10.r), // Adjusted for ScreenUtil
                      ),
                      child: Text(
                        'Forfeit 1',
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          fontSize: 16.sp, // Adjusted for ScreenUtil
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    child: Container(
                      width: 172.w,
                      height: 61.h,
                      margin: EdgeInsets.all(20.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(
                            10.r), // Adjusted for ScreenUtil
                      ),
                      child: Text(
                        'Forfeit 2',
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          fontSize: 16.sp, // Adjusted for ScreenUtil
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    child: Container(
                      width: 172.w,
                      height: 61.h,
                      margin: EdgeInsets.all(20.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(
                            10.r), // Adjusted for ScreenUtil
                      ),
                      child: Text(
                        'Forfeit 3',
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          fontSize: 16.sp, // Adjusted for ScreenUtil
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Spools boulder, text and link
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
                  // link to take to spools, screen 7
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const Screen7()),
                      );
                    },
                    child: Text(
                      "Spools",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        // drop shadow effect
                        shadows: [
                          Shadow(
                            offset: Offset(2.0.w, 2.0.h),
                            blurRadius: 3.0.r,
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

          // Play boulder, text and link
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
                  // link to game play, screen 6
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const GameCountDown()), // Ensure it navigates back to LandScreen
                      );
                    },
                    child: Text(
                      "Play",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        // drop shadow effect
                        shadows: [
                          Shadow(
                            offset: Offset(2.0.w, 2.0.h),
                            blurRadius: 3.0.r,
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

          //Rules boulder
          Align(
            alignment: Alignment(0.1, 1.0),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/homerock.png',
                  width: 125.w,
                  height: 78.h,
                ),
                Positioned(
                  top: 20.h,
                  left: 20.w,
                  // link to rules, screen 2
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Screen2()), // Ensure it navigates back to LandScreen
                      );
                    },
                    child: Text(
                      "Rules",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        // drop shadow effect
                        shadows: [
                          Shadow(
                            offset: Offset(2.0.w, 2.0.h),
                            blurRadius: 3.0.r,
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
