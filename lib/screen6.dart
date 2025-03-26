import 'package:deez_nuts_build_1/screen5.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import flutter_screenutil


import 'package:deez_nuts_build_1/src/game_buttons.dart';
// screen 6 is the game play screen!!!

class Screen6 extends StatelessWidget {
  const Screen6({super.key});

  //add icon list imagicons here

  //check the winner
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

  ///custom dialog call backs ??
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
        //app bar to show: rock dollar count, avatar/opponent and game score.
        //add safearea for opponent avatar/
        AppBar(
            backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
            //add a grey textbox background and connect the rock_dollar png to the text '30'
            //create the counter linking to the rock dollars/game result adjustments!!!!
            //create the counter adjustment code connected to win/loss score!!!

            leading: Container(
              decoration: BoxDecoration(
                  color: const Color(0xFFA0A9B2),
                  borderRadius: BorderRadius.circular(15)),
              child: Image.asset(
                'assets/images/rock_dollar.png',
                width: 48.0.w,
                height: 48.0.h,
                fit: BoxFit.contain,
              ),
            ),
            title: Text(
              '30',
              //add the score counter and the dollar sign !!!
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

            //the user avatar, score, and opponent avatar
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
            ]),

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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Column for game board area
              //the opening game message appears -choose!

              //Container(
              //update this container with the different functions
              //first the text box choose!, dialog box - appear on page open/disappear on button press
              //then show the two game pieces user and opponent, open page with two game pieces moved to center frame
              //then show text -win! or lose! open new dialog box with result text
              // )
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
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
                    ),
                  ],
                ),
              ),

              // the row for rock/paper/scissors image/asset buttons
              //link each game piece button to the corrosponding action!!!

              Container(
                height: 230.h,
                margin: EdgeInsets.all(15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Image.asset('assets/images/game_rock.png',
                        fit: BoxFit.scaleDown),
                    //add child button to send to game board

                    Image.asset('assets/images/game_paper.png',
                        fit: BoxFit.scaleDown),
                    //add child button to send to game board

                    Image.asset(
                      'assets/images/game_scissors.png',
                      fit: BoxFit.scaleDown,
                    ),
                    //add child button to send to game
                  ],
                ),
              ),
            ],
          ),
        ),
      ]),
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



//////code to try and make a game frame
///          // Game screen frame add here in bottom widget
 //         Image.asset('assets/images/rockframe.png',
   //       width: MediaQuery.of(context).size.width,
     //     height: MediaQuery.of(context).size.height,
       //   fit: BoxFit.cover,
         // ),