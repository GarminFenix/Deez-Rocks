import 'package:deez_nuts_build_1/game_components/rock_dollars.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import flutter_screenutil
import 'package:deez_nuts_build_1/screen6.dart';
import 'dart:async';

import 'package:provider/provider.dart';

// screen 6 loading screen - trying to create the loading screen seperatley.

//TODO: try to top autoplay of countdown at go and navigate to Screen6

//possibly use AnimatedSwitcher delay, or await Future.delayed, or animated controller set up??

class GameCountDown extends StatefulWidget {
  const GameCountDown({super.key});

  @override
  _GameCountDownState createState() => _GameCountDownState();
}

class _GameCountDownState extends State<GameCountDown> {
  late final Timer timer;

  final values = [
    RockCountThree(),
    RockCountTwo(),
    RockCountOne(),
    RockCountGo(),
   
  ];
  int _index = 0;

  get rockDollarsTotal => 30;

  @override
  void initState() {
    super.initState();
    int counter = 0;

    timer = Timer.periodic(Duration(seconds: 2), (timer) {
      if (counter < 3) {
      setState(() => _index++);
      counter++;
      } else {
        timer.cancel();

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Screen6()),
        );
      }
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [
          //display for the rockdollars icon and total.
          RockDollarsTotal(rockDollarTotal: rockDollarsTotal),

          // Background call funcrtion for the Rock for loading screen.
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Align(alignment: Alignment.center),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child:
                        //3,2,1 count down on opening of screen6.
                        AnimatedSwitcher(
                      duration: Duration(seconds: 2),
                      key: UniqueKey(),
                      child: values[_index % values.length],
                    ),
                  ),
                ),
              ],
            ),
          ),

          //delete later  just to get to screen6_loading page
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Screen6()),
              );
            },
          ),

          ///
        ],
      ),
    );
  }
}

//find below the created widgets which have been called within the code above.

//combines the rock image and the text go Widgets
class RockCountGo extends StatelessWidget {
  const RockCountGo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            CountRock(),
            Center(
              child: CountGo(),
            ),
          ],
        ),
      ],
    );
  }
}

class RockCountOne extends StatelessWidget {
  const RockCountOne({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            CountRock(),
            Center(
              child: CountOne(),
            ),
          ],
        ),
      ],
    );
  }
}

class RockCountTwo extends StatelessWidget {
  const RockCountTwo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            CountRock(),
            Center(
              child: CountTwo(),
            ),
          ],
        ),
      ],
    );
  }
}

class RockCountThree extends StatelessWidget {
  const RockCountThree({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog.fullscreen(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              CountRock(),
              Center(
                child: CountThree(),
              ),
            ],
          ),
        ],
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
    return Image.asset(
      'assets/images/boulder_link_sc1.png',
      width: 325.0.w,
      height: 325.0.h,
      alignment: Alignment.bottomLeft,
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
}
