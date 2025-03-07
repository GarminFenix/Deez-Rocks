import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'screen5.dart';
import 'dart:io';

// screen 6a is the spools upload screen

class Screen6a extends StatelessWidget {
  const Screen6a({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [
          // rockframe positioned at the top
          Positioned(
            top: -40.0,  // Position at the top of the screen
            left: 0.0, // Align to the left of the screen
            right: 0.0, // Align to the right of the screen
            child: SizedBox(
              width: 645,
              height: 998,
              child: Image.asset(
                'assets/images/rockframe.png',
                fit: BoxFit.contain,
              ),
            ),
          ),

          // "Forfeit" text
          Positioned(
            top: 145,
            left: 120.5,
            child: Text(
              "Forfeit",
              style: TextStyle(
                fontFamily: 'KyivTypeTitling',
                color: const Color.fromARGB(255, 255, 255, 255),
                fontSize: 48,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationColor: Color.fromARGB(255, 255, 255, 255),
                decorationThickness: 1.0,
                // drop shadow effect
                shadows: [
                  Shadow(
                    offset: Offset(2.0, 2.0),
                    blurRadius: 3.0,
                    color: Color.fromARGB(255, 0, 0, 0),
                  ),
                ],
              ),
            ),
          ),

         
          // Cancel boulder, text and link to screen 5 (home)
          Align(
            alignment: Alignment(-1.0, 0.85),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/boulder_link_sc1.png',
                  width: 184.0,
                  height: 184.0,
                ),
                Positioned(
                  top: 75,
                  left: 70,
                  // link to home screen 5
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Screen5()),
                      );
                    },
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        // drop shadow effect
                        shadows: [
                          Shadow(
                            offset: Offset(2.0, 2.0),
                            blurRadius: 3.0,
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

          // Continue boulder, text. Can only continue when uploaded!
          Align(
            alignment: Alignment(0.75, 0.85),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/boulder_link_sc1.png',
                  width: 184.0,
                  height: 184.0,
                ),
                Positioned(
                  top: 75,
                  left: 50,
                  // link to sort to spools rules pop up warning once uploaded completed need to do!!!!
                  // child: GestureDetector(
                  //   onTap: () {
                  //     Navigator.push(
                  //       context,
                  //       MaterialPageRoute(builder: (context) => const Screen6()),
                  //     );
                  //   },
                  child: Text(
                    "Continue",
                    style: TextStyle(
                      fontFamily: 'KyivTypeTitling',
                      color: const Color.fromARGB(255, 255, 255, 255),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      // drop shadow effect
                      shadows: [
                        Shadow(
                          offset: Offset(2.0, 2.0),
                          blurRadius: 3.0,
                          color: Color.fromARGB(255, 0, 0, 0),
                        ),
                      ],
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
