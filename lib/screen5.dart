import 'package:deez_nuts_build_1/screen7.dart';
import 'package:flutter/material.dart';

import 'screen6.dart';

// screen 5 is the Home (in terms of the game) screen!!!

class Screen5 extends StatelessWidget {
  const Screen5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [

          // Rock dollar currency widget
          Container(
            alignment: Alignment.topLeft,
            width: 115,
            height: 72.5,
            margin: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFFA0A9B2),
              borderRadius: BorderRadius.circular(15)),

              child: Image.asset(
                'assets/images/rock_dollar_currency_symbol.png',
                  height: 65, 
                  width: 65,
                  fit: BoxFit.contain,
                  
                  ),
                ),
              
    

          // large background boulder
          Align(
            alignment: Alignment(1.0, -0.8),
            child: SizedBox(
              width: 482, 
              height: 785, 
              child: Image.asset(
                'assets/images/large_back_boulder.png',
                fit: BoxFit.contain, 
              ),
            ),
          ),
          

          Align(
            alignment: Alignment(0.0, -0.77),
            child: Container(
              width:430,
              height: 125,
              alignment: Alignment.center,
              margin: EdgeInsets.all(15),
              decoration: BoxDecoration(
              color: const Color(0xFFD9D9D9),
              borderRadius: BorderRadius.circular(12)),
              child: Text('Home',
              style: TextStyle(
                fontFamily: 'KyivTypeTitling',
                color: const Color(0xFF000000),
                fontSize: 36,
                //fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationThickness: 1.0,

               ),
              ),
             ),
            ),


         // Spools boulder, text and link
          Align(
            alignment: Alignment(-1.25, 1.0),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/boulder_link_sc1.png',
                  width: 184.0,
                  height: 184.0,
                ),
                Positioned(
                  top: 75,
                  left: 75,
                  // link to take to spools, screen 7
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Screen7()), 
                      );
                    },
                    child: Text(
                      "Spools",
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


          // Play boulder, text and link
          Align(
            alignment: Alignment(1.0, 1.0),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/boulder_link_sc1.png',
                  width: 184.0,
                  height: 184.0,
                ),
                Positioned(
                  top: 75,
                  left: 75,
                  // link to game play, screen 6
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Screen6()), // Ensure it navigates back to LandScreen
                      );
                    },
                    child: Text(
                      "Play",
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
        ],
      ),
    );
  }
}