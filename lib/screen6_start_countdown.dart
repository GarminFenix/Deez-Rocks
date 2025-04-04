import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:async'; 
import 'screen6.dart'; 


// screen for the initial countdown at start of the game

class StartCountDown extends StatefulWidget {
  final String opponentId; // Accept opponentId to pass to screen 6

  const StartCountDown({Key? key, required this.opponentId}) : super(key: key);

  @override
  _StartCountDownState createState() => _StartCountDownState();
}


class _StartCountDownState extends State<StartCountDown> {
  int countdown = 3; 
  String displayText = "3"; 
  late Timer countdownTimer;

  @override
  void initState() {
    super.initState();
    startCountdown();
  }

  void startCountdown() {
  countdownTimer = Timer.periodic(Duration(seconds: 1), (timer) {
    if (countdown > 1) {
      setState(() {
        countdown--;
        displayText = countdown.toString();
      });
    } else {
      setState(() {
        displayText = "Go!";
      });
      timer.cancel(); // Stop the timer

      // Navigate after a brief delay
      Future.delayed(Duration(seconds: 1), () {
        if (mounted) {
          setState(() {
            displayText = ""; // Clear the display text before navigating (optional)
          });
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Screen6(opponentId: widget.opponentId)),
          );
        }
      });
    }
  });
}


  @override
  void dispose() {
    countdownTimer.cancel(); // Clean up the timer
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [
          // Background boulder
          Positioned(
            top: 0.0.h,
            left: -50.w,
            child: Container(
              width: 1.sw + 100.w, 
              height: 700.h,
              child: Image.asset(
                'assets/images/large_back_boulder.png',
              ),
            ),
          ),

          // Countdown text
          Center(
            child: Text(
              displayText, // Countdown or "Go!"
              style: TextStyle(
                fontFamily: 'KyivTypeTitling',
                fontSize: 120.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    offset: Offset(2.w, 2.h),
                    blurRadius: 5.sp,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
