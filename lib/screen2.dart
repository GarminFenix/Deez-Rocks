import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import flutter_screenutil
import 'landscreen.dart'; // Import the LandScreen file

// Screen 2 is the rules screen!!!

class Screen2 extends StatelessWidget {
  const Screen2({super.key});

  @override
  Widget build(BuildContext context) {
    final ScrollController _scrollController = ScrollController();
    

    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [
          // Large background boulder. 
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

          // "Rules" Title text
          Positioned(
            top: 100.h,
            left: 140.w,
            child: Semantics(
              label: 'Rules title',
              hint: 'Describes the rules of the game',
            child: Text(
              "Rules",
              style: TextStyle(
                fontFamily: 'KyivTypeTitling',
                color: const Color.fromARGB(255, 255, 255, 255),
                fontSize: 48.sp,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationColor: Color.fromARGB(255, 255, 255, 255),
                decorationThickness: 1.0.sp,
                // Drop shadow effect
                shadows: [
                  Shadow(
                    offset: Offset(2.w, 2.h),
                    blurRadius: 3.sp,
                    color: Color.fromARGB(255, 0, 0, 0),
                  ),
                ],
              ),
            ),
            ),
          ),

          // Scrolling Rules text container
          Positioned(
            top: 170.h,
            left: 30.w,
            child: Semantics(
              label: 'Rules',
              hint: 'Detailed information about the rules of the game',
            child: Container(
              width: 350.w, 
              height: 300.h, 
              decoration: BoxDecoration(
                color: Color.fromRGBO(255, 255, 255, 0.0),
                borderRadius: BorderRadius.circular(10.w),
              ),
              // scrollbar
              child: Scrollbar(
                controller: _scrollController,
                thumbVisibility: true,
                child: SingleChildScrollView(
                  controller: _scrollController,
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[

                      // rule 1 text
                      Text(
                        "1. Each player starts with 30 Rock Dollars",
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          color: const Color.fromARGB(255, 255, 255, 255),
                          fontSize: 20.sp,
                          // Drop shadow effect
                          shadows: [
                            Shadow(
                              offset: Offset(2.w, 2.h),
                              blurRadius: 3.sp,
                              color: Color.fromARGB(255, 0, 0, 0),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10.h),
                      // rule 2 text
                      Text(
                        "2. If you win a game of rock, paper scissors, you win 5 Rock Dollars",
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          color: const Color.fromARGB(255, 255, 255, 255),
                          fontSize: 20.sp,
                          // Drop shadow effect
                          shadows: [
                            Shadow(
                              offset: Offset(2.w, 2.h),
                              blurRadius: 3.sp,
                              color: Color.fromARGB(255, 0, 0, 0),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10.h),
                      // rule 3 text
                      Text(
                        "3. If you lose a game it will cost you 15 Rock Dollars, unless you complete a forfeit",
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          color: const Color.fromARGB(255, 255, 255, 255),
                          fontSize: 20.sp,
                          // Drop shadow effect
                          shadows: [
                            Shadow(
                              offset: Offset(2.w, 2.h),
                              blurRadius: 3.sp,
                              color: Color.fromARGB(255, 0, 0, 0),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10.h),
                      // rule 4 text
                      Text(
                        "4. Forfeits are selected from the winning player’s list at random. The loser must film proof of completing the forfeit and upload it for the winner to confirm. These videos are called spools",
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          color: const Color.fromARGB(255, 255, 255, 255),
                          fontSize: 20.sp,
                          // Drop shadow effect
                          shadows: [
                            Shadow(
                              offset: Offset(2.w, 2.h),
                              blurRadius: 3.sp,
                              color: Color.fromARGB(255, 0, 0, 0),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10.h),
                      // rule 5 text
                      Text(
                        "5. All spools are reviewed by the community to ensure compliance with the rules, both for losers and winners",
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          color: const Color.fromARGB(255, 255, 255, 255),
                          fontSize: 20.sp,
                          // Drop shadow effect
                          shadows: [
                            Shadow(
                              offset: Offset(2.w, 2.h),
                              blurRadius: 3.sp,
                              color: Color.fromARGB(255, 0, 0, 0),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10.h),
                      // rule 6 text
                      Text(
                        "6. Failure to follow rules will result in either Rock Dollar fines or banishment from the game",
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          color: const Color.fromARGB(255, 255, 255, 255),
                          fontSize: 20.sp,
                          // Drop shadow effect
                          shadows: [
                            Shadow(
                              offset: Offset(2.w, 2.h),
                              blurRadius: 3.sp,
                              color: Color.fromARGB(255, 0, 0, 0),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          ),

          // Back boulder, text, and link
          Positioned(
            bottom: -20.h,
            left: 100.w,
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/boulder_link_sc1.png',
                  width: 184.w,
                  height: 184.h,
                ),
                Positioned(
                  top: 75.h,
                  left: 75.w,
                  child: Semantics(
                    label: 'Back button to home screen',
                    hint: 'Link to go back to the home screen',
                    button: true,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const LandScreen()), // Ensure it navigates back to LandScreen
                      );
                    },
                    child: Text(
                      "Back",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        // Drop shadow effect
                        shadows: [
                          Shadow(
                            offset: Offset(2.w, 2.h),
                            blurRadius: 3.sp,
                            color: Color.fromARGB(255, 0, 0, 0),
                          ),
                        ],
                      ),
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
