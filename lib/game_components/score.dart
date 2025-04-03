import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:deez_nuts_build_1/screen6.dart';


class ScoreCard extends StatelessWidget {
  const ScoreCard({
    super.key,
    required this.player1Score,
    required this.player2Score,
  });

  final int player1Score;
  final int player2Score;

  @override
  Widget build(BuildContext context) {
    return Text(
      '   ' '$player1Score' ' - ' '$player2Score' '   ',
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


//when the win/loss decided - update the player1Score, and player2Score

// int _player1Score = 0;

// int _plaeyer2Score = 0;

// //TODO: connect opponent score counter to the Score on game page and to the game functions
// void _player1Score() {
//   setState(() {
//     if (user == Win):
//     _player1 += 1;
//     else:
//     return _player1Score; 
//   });
// }

// //TODO: connect opponent score counter to the Score on game page and to the game functions
// void _player2Score() {
//   setState(() {
//     if (player2 == Win):
//     _player2Score += 1;
//     else:
//     return _player2Score; 
//   });
// }



