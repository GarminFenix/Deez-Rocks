/*import 'package:deez_nuts_build_1/screen5.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import flutter_screenutil
import 'package:deez_nuts_build_1/screen6.dart';

// screen 6 loading screen - trying to create the loading screen seperatley.

//TODO: try to center the background rock, then center the text on top,
//TODO: try to sequence autoplay the countdown to game

//possibly use AnimatedSwitcher delay, or await Future.delayed, or animated controller set up??

class Screen6Loading extends StatelessWidget {
  const Screen6Loading({super.key});

  @override
  Widget build(BuildContext context) {
    //TODO:connect the int for userScore, opponentScore, rockdollarTotal to counters which work through full app,
    //TODO: and are stored in the firebase user profile.
    int userScore = 0;

    int opponentScore = 0;

    int rockDollarTotal = 30;

    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [
          // Background call funcrtion for the Rock for loading screen.
          Align(alignment: Alignment(0.0, 0.0), child: CountRock()),

          Column(
            children: [
              //The rockdollar container with grey background, icon, and count amount.
              //TODO: create the counter linking to the rock dollars/game result adjustments!!!!
              Row(
                children: [
                  //the call function for the decorated container with rockdollar icon and rockdollar counter total.
                  RockDollarsTotal(rockDollarTotal: rockDollarTotal),

                  //app bar to show: avatar/opponent and game score. rockdollar container seperate below
                  Expanded(
                    child: Container(
                      alignment: Alignment.topRight,
                      width: 200.0.w,
                      height: 45.0.h,
                      margin: EdgeInsets.all(8.0.w),
                      child: SizedBox(
                        width: 200.0.w,
                        height: 45.0.h,
                        child: Row(
                          //the user avatar, score, and opponent avatar,
                          //create the counter adjustment code connected to win/loss score!!!
                          children: [
                            CircleAvatar(
                                //TODO: add fetch code for user avatar!!!
                                ),

                            //TODO: Score card -create score updates for user/opponent based on game outcomes.

                            ScoreCard(
                                userScore: userScore,
                                opponentScore: opponentScore),

                            //TODO: add the score counter!!!
                            ////if user wins
                            //return userScore +=1, opponentScore == opponentScore;

                            //else if user loses
                            //return opponentScore +=1, userScore == userScore;

                            //else draw score stays same
                            //return userScore == userScore, opponenentScore == opponentScore;

                            //add a clear scores after each game or initialise 0 - 0 scores at start of game...

                            CircleAvatar(

                                //TODO: add fetch code for accessing the the opponent avatar!!!

                                ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              //TODO: game board, pieces and text section
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Align(alignment: Alignment.center),

                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Expanded(
                        child: SafeArea(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              //3,2,1 count down on opening of screen6.

                              // AnimatedSwitcher(
                              //   duration: Duration(seconds: 3),
                              //    child:  CountThree()
                              // )

                              //use to call the boulder background with the number 3 on it
                               Align(alignment: Alignment(0.0, 0.0), child:CountThree(),),

                              //use to call the boulder background with the number 2 on it
                              // CountTwo(),

                              // use to call the boulder background with the number 1 on it
                              // CountOne(),

                              //use to call the boulder background with the word GO! on it
                              // CountGo(),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // the row for rock/paper/scissors image/asset buttons
                    //TODO: link each game piece button to the corrosponding action!!!

                    SafeArea(
                      child: Container(
                        height: 150.0.h,
                        margin: EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class RockDollarsTotal extends StatelessWidget {
  const RockDollarsTotal({
    super.key,
    required this.rockDollarTotal,
  });

  final int rockDollarTotal;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topLeft,
      width: 100.0.w,
      height: 45.0.h,
      margin: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
          color: const Color(0xFFA0A9B2),
          borderRadius: BorderRadius.circular(15.r)),
      child: SizedBox(
        width: 100.0.w,
        height: 45.0.h,
        child: Container(
          decoration: BoxDecoration(
              color: const Color(0xFFA0A9B2),
              borderRadius: BorderRadius.circular(15.r)),
          child: Row(
            children: [
              Image.asset(
                'assets/images/rock_dollar.png',
                width: 48.0.w,
                height: 48.0.h,
                fit: BoxFit.contain,
              ),
              Text(
                '$rockDollarTotal', //replace the '30' with '${'return amount'}',
                //add the score counter function!!!
                style: TextStyle(
                  fontFamily: 'KyivTypeTitling',
                  color: const Color.fromARGB(255, 255, 255, 255),
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ScoreCard extends StatelessWidget {
  const ScoreCard({
    super.key,
    required this.userScore,
    required this.opponentScore,
  });

  final int userScore;
  final int opponentScore;

  @override
  Widget build(BuildContext context) {
    return Text(
      '   ' '$userScore' ' - ' '$opponentScore' '   ',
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
    );
  }
}

//background Rock for loading count down
class CountRock extends StatelessWidget {
  const CountRock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment(-10.0, 0.0),
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/boulder_link_sc1.png"),
            fit: BoxFit.fitWidth,
          ),
        ),
        child: null,
      ),
    );
  }
}

class CountGo extends StatelessWidget {
  const CountGo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      "GO! ",
      style: TextStyle(
        fontFamily: 'KyivTypeTitling',
        color: const Color.fromARGB(255, 255, 255, 255),
        fontSize: 55.sp,
        fontWeight: FontWeight.bold,
        //drop shadow effect
        shadows: [
          Shadow(
            offset: Offset(2.0.w, 2.0.h),
            blurRadius: 3.0.sp,
            color: Color.fromARGB(255, 0, 0, 0),
          ),
        ],
      ),
    );
  }
}

class CountOne extends StatelessWidget {
  const CountOne({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      "1  ",
      style: TextStyle(
        fontFamily: 'KyivTypeTitling',
        color: const Color.fromARGB(255, 255, 255, 255),
        fontSize: 55.sp,
        fontWeight: FontWeight.bold,
        //drop shadow effect
        shadows: [
          Shadow(
            offset: Offset(2.0.w, 2.0.h),
            blurRadius: 3.0.sp,
            color: Color.fromARGB(255, 0, 0, 0),
          ),
        ],
      ),
    );
  }
}

class CountTwo extends StatelessWidget {
  const CountTwo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      "2  ",
      style: TextStyle(
        fontFamily: 'KyivTypeTitling',
        color: const Color.fromARGB(255, 255, 255, 255),
        fontSize: 55.sp,
        fontWeight: FontWeight.bold,
        //drop shadow effect
        shadows: [
          Shadow(
            offset: Offset(2.0.w, 2.0.h),
            blurRadius: 3.0.sp,
            color: Color.fromARGB(255, 0, 0, 0),
          ),
        ],
      ),
    );
  }
}

class CountThree extends StatelessWidget {
  const CountThree({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      "3  ",
      style: TextStyle(
        fontFamily: 'KyivTypeTitling',
        color: const Color.fromARGB(255, 255, 255, 255),
        fontSize: 55.sp,
        fontWeight: FontWeight.bold,
        //drop shadow effect
        shadows: [
          Shadow(
            offset: Offset(2.0.w, 2.0.h),
            blurRadius: 3.0.sp,
            color: Color.fromARGB(255, 0, 0, 0),
          ),
        ],
      ),
    );
  }
}*/
