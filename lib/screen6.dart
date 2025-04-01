import 'package:deez_nuts_build_1/screen5.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import flutter_screenutil

// screen 6 is the game play screen!!!

class Screen6 extends StatelessWidget {
  const Screen6({super.key});

  //TODO: add icon list imagicons here

  //TODO:  check the winner
  // void checkWinner(){
  //   var winner = -1;
  //   if(user.contains(r) && opponent.contains(s)){
  //     winner = user;
  //   }
  //   if(user.contains(p) && opponent.contains(r)){
  //    winner = user;
  //   }
  //   if(user.contains(s) && opponent.contains(r)){
  //     winner = user;
  //   }
  //   if(user.contains(r) && opponent.contains(p)){
  //     winner = opponent;
  //   }
  //   if(user.contains(p) && opponent.contains(s)){
  //     winner = opponent;
  //  }
  //   if(user.contains(s) && opponent.contains(r)){
  //     winner = opponent;
//    }
  //   if(user.contains(r) 77 opponent.contains(r)){
//      winner = null;
  //  }
  //if(user.contains(p) && opponent.contains(p)){
  //     winner = null;
  // }
  //if(user.contains(s) && opponent.contains(s)){
  //   winner = null;
  //}
  //if(winner != null){
  // if(winner == user){
  // showDialog(
  // context: context, builder: (_) => new CustomDialog('You Won!'));
  //     } else{
  //      /add dialog
  //   }
  //  }
  // }

  ///TODO: custom dialog call backs ??
  ///class CustomDialog extends StatelessWidget{
  //final title;
  //final content;
  //final VoidCallback callback;
//  final actionText;

  //CustomDialog(this.title, this.content, this.callback, [this.actionText="Reset"]);
  //@override
  //Widget build(BuildContext context) {
  //  return new AlertDialog(
  //    title: new Text(title),
  //    content: new Text(content),
  //    actions: <Widget>[
  //      new ElevatedButton(context,
  //  onPressed: callback,
  //    color: Colors.white,
  //      ),
  // ]
  // );
  //}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(children: [
        //app bar to show: avatar/opponent and game score. rockdollar container seperate below
        AppBar(
          backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),

          //the user avatar, score, and opponent avatar,
          //create the counter adjustment code connected to win/loss score!!!
          actions: [
            CircleAvatar(
                //add user avatar!!!
                ),

            //TODO: Score card -start at 0 - 0,  update after game to either 1 -0 or 0 - 1
            EmptyScoreCard(
                //add loop update via game results
                ),

            //if user wins they see this score
            // WinScoreCard(),

            //else if user loses they see this score card
            // LoseScoreCard(),

            //else draw keep EmptyScoreCard

            //add the score counter!!!

            CircleAvatar(

                //add the opponent avatar!!!

                ),
          ],
        ),

        //TODO: rockdollar container show: rock dollar count,
        //add a grey textbox background and connect the rock_dollar png,
        //create the counter linking to the rock dollars/game result adjustments!!!!
        Container(
          alignment: Alignment.topLeft,
          width: 100.0.w,
          height: 45.0.h,
          margin: EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: const Color(0xFFA0A9B2),
              borderRadius: BorderRadius.circular(15)),
          child: SizedBox(
            width: 100.0.w,
            height: 45.0.h,
            child: Container(
              decoration: BoxDecoration(
                  color: const Color(0xFFA0A9B2),
                  borderRadius: BorderRadius.circular(15)),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/rock_dollar.png',
                    width: 48.0.w,
                    height: 48.0.h,
                    fit: BoxFit.contain,
                  ),
                  Text(
                    '30',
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
        ),
        //end the rockdollar currency widget

        // Game Frame container
        GameFrame(),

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
                        //3,2,1 count down on opening of screen6.

                        
                        ////row containing the rock image and count number 3 centered
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   children: [
                        //     Stack(
                        //       alignment: Alignment.center,
                        //       children: [
                        //         CountRock(),
                        //         Center(
                        //           child: CountThree(),
                        //         ),
                        //       ],
                        //     ),
                        //   ],
                        // ),

                        ////row containing the rock image and count number 2 centered
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   children: [
                        //     Stack(
                        //       alignment: Alignment.center,
                        //       children: [
                        //         CountRock(),
                        //         Center(
                        //           child: CountTwo(),
                        //         ),
                        //       ],
                        //     ),
                        //   ],
                        // ),

                        
                        ////row containing the rock image and count number one centered// Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   children: [
                        //     Stack(
                        //       alignment: Alignment.center,
                        //       children: [
                        //         CountRock(),
                        //         Center(
                        //           child: CountOne(),
                        //         ),
                        //       ],
                        //     ),
                        //   ],
                        // ),

                        ////row containing the rock image and count Go text centered
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   children: [
                        //     Stack(
                        //       alignment: Alignment.center,
                        //       children: [
                        //         CountRock(),
                        //         Center(
                        //           child: CountGo(),
                        //         ),
                        //       ],
                        //     ),
                        //   ],
                        // ),

                        // then choose text appears.

                        // Choose(),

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

                        TieBreaker(),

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
                              //add navigation to the firebase database for the game_function
                              //to assess the user vs opponent  outcome.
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
      ]),
    );
  }
}

class CountGo extends StatelessWidget {
  const CountGo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: ('Go text to prompt game start'),
      child: Text(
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
    return Semantics(
      label: ('Number one text'),
      child: Text(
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
    return Semantics(
      label: ('Number two text'),
      child: Text(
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
      ),
    );
  }
}

class CountRock extends StatelessWidget {
  const CountRock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: ('Background countdown Rock image'),
      child: Image.asset(
        'assets/images/boulder_link_sc1.png',
        width: 325.0.w,
        height: 325.0.h,
        alignment: Alignment.bottomLeft,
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
    return Semantics(
      label: ('Number three text'),
      child: Text(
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
      ),
    );
  }
}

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

class TieBreaker extends StatelessWidget {
  const TieBreaker({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      "Tie Breaker !",
      style: TextStyle(
        fontFamily: 'KyivTypeTitling',
        color: const Color.fromARGB(255, 255, 255, 255),
        fontSize: 45.sp,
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

// class LoseScoreCard extends StatelessWidget {
//   const LoseScoreCard({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       '  0 - 1  ',
//       style: TextStyle(
//           fontFamily: 'KyivTypeTitling',
//           color: const Color.fromARGB(255, 255, 255, 255),
//           fontSize: 24.sp,
//           fontWeight: FontWeight.bold,
//           // drop shadow effect
//           shadows: [
//             Shadow(
//               offset: Offset(2.0.w, 2.0.h),
//               blurRadius: 3.0.sp,
//               color: Color.fromARGB(255, 0, 0, 0),
//             ),
//           ]),
//     );
//   }
// }

// class WinScoreCard extends StatelessWidget {
//   const WinScoreCard({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       '  1 - 0  ',
//       style: TextStyle(
//           fontFamily: 'KyivTypeTitling',
//           color: const Color.fromARGB(255, 255, 255, 255),
//           fontSize: 24.sp,
//           fontWeight: FontWeight.bold,
//           // drop shadow effect
//           shadows: [
//             Shadow(
//               offset: Offset(2.0.w, 2.0.h),
//               blurRadius: 3.0.sp,
//               color: Color.fromARGB(255, 0, 0, 0),
//             ),
//           ]),
//     );
//   }
// }

class ScoreCard extends StatelessWidget {
  const ScoreCard({
    super.key,
  });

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
    return Semantics(
      label: ('Instruction to choose a button'),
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
    );
  }
}

class Win extends StatelessWidget {
  const Win({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: ('Win result announcement'),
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
    );
  }
}

class Lose extends StatelessWidget {
  const Lose({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: ('Lose result announcement'),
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
    );
  }
}

class Draw extends StatelessWidget {
  const Draw({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: ('Draw result announcement'),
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
