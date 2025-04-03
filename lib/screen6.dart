import 'package:deez_nuts_build_1/screen5.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import flutter_screenutil

import 'package:deez_nuts_build_1/game_components/game_count_down.dart';
import 'package:deez_nuts_build_1/game_components/rock_dollars.dart';
import 'package:deez_nuts_build_1/game_components/score.dart';

// screen 6 is the game play screen!!!

class Screen6 extends StatelessWidget {
  const Screen6({super.key});
  
 
  @override
  Widget build(BuildContext context) {
    int player1Score = 0;

    int player2Score = 0;

    int rockDollarTotal = 30;

    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(children: [
        // Game Frame container
        GameFrame(),
        Column(
          children: [
            Row(
              children: [
                //the call function for tand the rockdollar container displaying rockdollar icon and rockdollar counter total.
                RockDollarsTotal(rockDollarTotal: rockDollarTotal),

                //app bar placement to show: player1 and player 2 avatars, and the game score card, 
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
                              player1Score: player1Score,
                              player2Score: player2Score),

                          //TODO: in firebase add the score counter!!!
                          ////if player1Score wins
                          //return player1Score +=1, player2Score == player2Score;

                          //else if player1Score loses
                          //return player2Score +=1, player1Score == player1Score;

                          //else draw score stays same
                          //return player1Score == player1Score, player2Score == player2Score;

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
          ],
        ),

        //TODO: game board, pieces and text section
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Align(alignment: Alignment.center),

              //TODO: Column for game board area
              //TODO: create the loop for best out of three games
              //TODO: complete the loop for the individual game
              //the opening game message appears -choose!

              //Container(
              //update this container with the different functions
              //first the text box choose!, dialog box - appear on page open/disappear on button press
              //then show the two game pieces user and opponent, open page with two game pieces moved to center frame
              //then show text -win! or lose! open new dialog box with result text
              // )
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Expanded(
                  child: SafeArea(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        //redirect to GameCountDown for 3,2,1, Go! countdown then open screen6 for gameplay.

                        //then return here after GameCountDown countdown has been completed.
                        //next the Choose text should appear with the game buttons.

                        // use to have choose text appears.

                        Choose(),

                        //if user and opponent select a game object,
                        //create loop to assess the outcome and return below approriate game object set.
                        //add continue button, or timer to move from game objects to result text,
                        //from result text move to appropriate spools page
                        //game objects selected by user and opponent

                        ////Centers the user and opponent choice rock v rock,
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   children: [
                        //     ChosenRock(),
                        //     ChosenRock(),
                        //   ],
                        // ),

                        ////Centers the user and opponent choice rock v paper.
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        //   children: [
                        //     ChosenRock(),
                        //     ChosenPaper(),
                        //   ],
                        // ),

                        ////Centers the user and opponent choice rock v scissors
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        //   children: [
                        //     ChosenRock(),
                        //     ChosenScissors(),
                        //   ],
                        // ),

                        ////Centers the user and opponent choice paper v rock
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        //   children: [
                        //    ChosenPaper(),
                        //    ChosenRock(),
                        //   ],
                        // ),

                        ////Centers the user and opponent choice paper v paper.
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        //   children: [
                        //     ChosenPaper(),
                        //     ChosenPaper(),
                        //   ],
                        // ),

                        ////Centers the user and opponent choice paper v scissors.
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        //   children: [
                        //     ChosenPaper(),
                        //     ChosenScissors(),
                        //   ],
                        // ),

                         ////Centers the user and opponent choice scissors v rock.
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        //   children: [
                        //     ChosenScissors(),
                        //     ChosenRock(),
                        //   ],
                        // ),

                         ////Centers the user and opponent choice scissors v paper
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                        //   children: [
                        //     ChosenScissors(),
                        //     ChosenPaper(),
                        //   ],
                        // ),

                        ////Centers the user and opponent choice scissors v scissors
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        //   children: [
                        //     ChosenScissors(),
                        //     ChosenScissors(),
                        //   ],
                        // ),

                        //Then once button is selected the user and opponents selections appear here

                        //if user wins this appears

                        // Win(),

                        //else if user loses this appears

                        // Lose(),

                        //else user and opponent tie and Draw appears - then restart the game

                        // Draw(),

                        // TieBreaker(),

                        // use the above widgets to initalise the required response from the looped game result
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
                    children: [
                      Semantics(
                        label: ('Rock selection button'),
                        child: GestureDetector(
                          child: TextButton(
                            onPressed: () {
                              //send choice to firebase collection
                              //add navigation to the firebase database for the game_function
                              //assess player1 v player2 choice and navigate to approrpraite text result.
                              // Navigator.push(context, 
                              // MaterialPageRoute(builder: (context) => )
                            },
                            child: Rock(),
                          ),
                        ),
                      ),
                      Semantics(
                        label: ('Paper selection button'),
                        child: GestureDetector(
                          child: TextButton(
                            onPressed: () {
                              //add navigation to the firebase database for the game_function
                              //to assess the user vs opponent  outcome.
                            },
                            child: Paper(),
                          ),
                        ),
                      ),
                      Semantics(
                        label: ('Scissors selection button'),
                        child: GestureDetector(
                          child: TextButton(
                            onPressed: () {
                              //add navigation to the firebase database for the
                              //to assess the user vs opponent  outcome.
                              // Navigator.pop(Choose());
                            },
                            child: Scissors(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        //         //delete later  just to get to screen6_loading page
        // GestureDetector(
        //   onTap: () {
        //     Navigator.push(
        //       context,
        //       MaterialPageRoute(builder: (context) => const GameCountDown()),
        //     );
        //   },
        // ),

        // ///Delete this line and above button
        
        
      ]),
    );
  }
}

//find below the created widgets which have been called within the code above.

class ChosenScissors extends StatelessWidget {
  const ChosenScissors({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: ('Selected Scissors image'),
      child: Image.asset(
        'assets/images/game_scissors.png',
        width: 165.0.w,
        height: 165.0.h,
        fit: BoxFit.contain,
      ),
    );
  }
}

class ChosenPaper extends StatelessWidget {
  const ChosenPaper({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: ('Selected Paper image'),
      child: Image.asset(
        'assets/images/game_paper.png',
        width: 165.0.w,
        height: 165.0.h,
        fit: BoxFit.contain,
      ),
    );
  }
}

class ChosenRock extends StatelessWidget {
  const ChosenRock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: ('Selected Rock image'),
      child: Image.asset(
        'assets/images/game_rock.png',
        width: 165.0.w,
        height: 165.0.h,
        fit: BoxFit.contain,
      ),
    );
  }
}



class GameFrame extends StatelessWidget {
  const GameFrame({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/rockframe_1.png"),
        ),
      ),
      child: null,
    );
  }
}


class Scissors extends StatelessWidget {
  const Scissors({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: ('Paper icon image'),
      child: Image.asset(
        'assets/images/game_scissors.png',
        width: 100.0.w,
        height: 100.0.h,
        fit: BoxFit.contain,
      ),
    );
  }
}

class Paper extends StatelessWidget {
  const Paper({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: ('Paper icon image'),
      child: Image.asset(
        'assets/images/game_paper.png',
        width: 100.0.w,
        height: 100.0.h,
        fit: BoxFit.contain,
      ),
    );
  }
}

class Rock extends StatelessWidget {
  const Rock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: ('Rock icon image'),
      child: Image.asset(
        'assets/images/game_rock.png',
        width: 105.0.w,
        height: 105.0.h,
        fit: BoxFit.contain,
      ),
    );
  }
}

class Choose extends StatelessWidget {
  const Choose({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 35.0),
      child: Dialog(
        backgroundColor: Color.fromRGBO(99, 177, 219, 1),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            height: 190.0.h,
            child: Center(
              child: Semantics(
                label: ('instruction to choose a button'),
                child: Text(
                  "Choose !",
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontSize: 55.sp,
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
          ),
        ),
      ),
    );
  }
}

class Win extends StatelessWidget {
  const Win({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 35.0),
      child: Dialog(
        backgroundColor: Color.fromRGBO(99, 177, 219, 1),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            height: 190.0.h,
            child: Center(
              child: Semantics(
                label: ('Win result announcement.'),
                child: Text(
                  "Win !",
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontSize: 55.sp,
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
          ),
        ),
      ),
    );
  }
}

class Lose extends StatelessWidget {
  const Lose({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 35.0),
      child: Dialog(
        backgroundColor: Color.fromRGBO(99, 177, 219, 1),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            height: 190.0.h,
            child: Center(
              child: Semantics(
                label: ('Lose result announcement.'),
                child: Text(
                  "Lose !",
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontSize: 55.sp,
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
          ),
        ),
      ),
    );
  }
}

class Draw extends StatelessWidget {
  const Draw({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 35.0),
      child: Dialog(
        backgroundColor: Color.fromRGBO(99, 177, 219, 1),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            height: 190.0.h,
            child: Center(
              child: Semantics(
                label: ('Draw result announcement.'),
                child: Text(
                  "Draw !",
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontSize: 55.sp,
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
          ),
        ),
      ),
    );
  }
}

class TieBreaker extends StatelessWidget {
  const TieBreaker({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 35.0),
      child: Dialog(
        backgroundColor: Color.fromRGBO(99, 177, 219, 1),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            height: 190.0.h,
            child: Center(
              child: Semantics(
                label: ('Text to declare a tie breaker round.'),
                child: Text(
                  "Tie Breaker !",
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontSize: 42.sp,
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
          ),
        ),
      ),
    );
  }
}




//build our game area

//build game buttons
//class GameButton(){
 //final id;
 //image gamePiece;
//bool enabled;  

//GameButton({this.id, this.image = gamePiece, this.enabled = true})
//}

//user = x and opponent = y
///build our rock button rock = r
///
///if opponent picks rock
/// if x = r and y = r then tie pop up and restart game round
///if opponent pics paper
/// if x= r and y = p then x= lose and y = wins
///if opponent picks scissors
/// if x = r and y = s then x = win and y = lose


///build our paper button  paper = p
///
//////if opponent picks rock
///  if x = p and y = rock then x = win and y = lose
///if opponent pics paper
///  if x = p and y = p then tie pop-up and restart game round
///if opponent picks scissors
///  if x = p and y = s then x = lose and y =win


///build our scissors button  scissors = s
///
///if opponent picks rock
///  if x = s and y = r then x = lose and y = win
///if opponent pics paper
///  if x = s and y = p then x = win and y = lose
///if opponent picks scissors
///  if x = s and y = s then tie pop-up and restart game round
///
///
///
///
//////
///
///Dialog box for paper opening


///below- make dialog for loop statement, includding the different dialog pop ups necessary and the image pop ups necessary.




///rock vs paper, scissors, rock
// child: Row(
//  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                  children: [
//                     Image.asset('assets/images/game_rock.png'),
//                     Image.asset('assets/images/game_paper.png'),
//                          ].).
//

//                           child: Row(
//  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
 //                 children: [
 //                    Image.asset('assets/images/game_rock.png'),
//                     Image.asset('assets/images/game_scissors.png'),
 //                         
  //                        ].)./
//
//                           child: Row(
//  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                  children: [
//                     Image.asset('assets/images/game_rock.png'),
//                     Image.asset('assets/images/game_rock.png'),
//                     ].).


//paper vs rock, paper, scissors
   //                                                  child: Row(
 // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
 //                 children: [
 //                   
   //                 Image.asset('assets/images/game_paper.png'),
 //                   Image.asset('assets/images/game_rock.png'),
 //                
    //                      ].).       
                          
                          
  //                  child: Row(
//  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //                children: [
//                    Image.asset('assets/images/game_paper.png'),
 //                   Image.asset('assets/images/game_scissors.png'),
    //                      
  //                        ].).                           child: Row(
//  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //            children: [
    //                Image.asset('assets/images/game_paper.png'),
     //               Image.asset('assets/images/game_paper.png'),
   //                  ].).       
                     
                     
  //scissors vs rock, paper, scissors
 //                    child: Row(
//  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //                children: [
 //                   Image.asset('assets/images/game_scissors.png'),
//                    Image.asset('assets/images/game_rock.png'),
//                        ].).    
  //                        
//                       child: Row(
//  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                  children: [
//                    Image.asset('assets/images/game_scissors.png'),
//                     Image.asset('assets/images/game_paper.png'),
//                          
//                          ].).
//
//                                                 child: Row(
//  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                  children: [
//                    Image.asset('assets/images/game_scissors.png'),
//                    Image.asset('assets/images/game_scissors.png'),
 //                         
 //                         ].).
