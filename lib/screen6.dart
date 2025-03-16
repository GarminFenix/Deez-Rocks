import 'package:deez_nuts_build_1/screen5.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import flutter_screenutil

// screen 6 is the game play screen!!!

class Screen6 extends StatelessWidget {
  const Screen6({super.key});

  //add iconlist imageicons here

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(children: [
        //app bar to show: rock dollar count, avatar/opponent and game score.
        //add safearea for opponent avatar/
        AppBar(
            backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
            //add a grey textbox background and connect the rock_dollar png to the text '30'
            //create the counter linking to the rock dollars/game result adjustments!!!!
            //create the counter adjustment code connected to win/loss score!!!
            leading: Image.asset(
              'assets/images/rock_dollar.png',
              width: 48.0.w,
              height: 48.0.h,
            ),
            title: Text(
              '30', //add the score counter and the dollar sign !!!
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
                  ]),
            ),
            actions: [
              CircleAvatar(//add user avatar!!!
                  ),
              Text(
                '  0 - 1  ',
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
                    ]),
              ), //add the score counter!!!
              CircleAvatar(//add the opponent avatar!!!
                  ),
            ]
            ),

        // Game Frame container
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/rockframe_1.png"),
            ),
          ),
          child: null,
        ),
        


        //game board, pieces and text section
        Center(
          child: Stack(
            children: [
              // Back boulder, text and link --remove!!!
              Align(
                alignment: Alignment.center,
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
                      // link to take to back to home
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Screen5()),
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
              // remove above section for the back boulder button when not needed!!!
              

              // Column for game board area
              //the opening game message appears -choose!
              Column(
                children: [
                  Expanded(
                      child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        "Choose !",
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
                      )
                    ],
                  )),

                  // the row for rock/paper/scissors image/asset buttons
                  //link each game piece button to the corrosponding action!!!
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/game_rock.png'),
                        //add child button to send to game board

                        Image.asset('assets/images/game_paper.png'),
                        //add child button to send to game board

                        Image.asset('assets/images/game_scissors.png'),
                        //add child button to send to game
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ]),
    );
  }
}
