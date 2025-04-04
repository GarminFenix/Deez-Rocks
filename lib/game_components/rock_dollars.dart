import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; 
import 'package:provider/provider.dart';
import 'package:deez_nuts_build_1/screen6.dart';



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
// RouteInformationReportingType

//update the rock dollars based on a win +5 or loss -15 during gameplay


//when the win/loss decided 
//- update the userRockDollars and opponentRockDollars


//TODO: fetch current rockDollar total from user and opponent accounts,
//through the firebase database

// int _userRockDollars = 30;

// int _opponentrockDollars = 30;

// //TODO: connect opponent score counter to the Score on game page and to the game functions
// void _userRockDollars() {
//   setState(() {
//     if (user == Win):
//     _userRockDollars += 1;
//     else:
//     return _userRockDollars; 
//   });
// }

// //TODO: connect opponent score counter to the Score on game page and to the game functions
// void _opponentRockDollars() {
//   setState(() {
//     if (opponent == Win):
//     _opponentrockDollars += 1;
//     else:
//     return _opponentrockDollars; 
//   });
// }
*/