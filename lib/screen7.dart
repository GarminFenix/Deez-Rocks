import 'package:flutter/material.dart';
import 'screen6a.dart';
import 'screen5.dart';

// screen 7 is the Spools screen!!!
class Screen7 extends StatelessWidget {
  const Screen7({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [

          // large background boulder
          Align(
            alignment: Alignment(1.0, -2.2),
            child: SizedBox(
              width: 482, 
              height: 785, 
              child: Image.asset(
                'assets/images/large_back_boulder.png',
                fit: BoxFit.contain, 
              ),
            ),
          ),
          // "Spools" title text
          Positioned(
            top: 50, 
            left: 140, 
            child: Text(
              "Spools",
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

          // Flag boulder, text and NEEDS LINK TO FLAG POP UP SEQUENCE
          Positioned(
            left: -45.0,
            bottom: 20.0,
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
                  // need to create link to flag pop sequence
                  // child: GestureDetector(
                  //   onTap: () {
                  //     Navigator.push(
                  //       context,
                  //       MaterialPageRoute(builder: (context) => const LandScreen()), // Ensure it navigates back to LandScreen
                  //     );
                  //   },
                  // ),
                  child: Text(
                    "Flag",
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

          // Verify boulder, text and NEEDS TO LINK TO NEXT SPOOL. linked for now to screen 6a for access
          Positioned(
            right: -13.0,
            bottom: 20.0,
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
                  // link to verify which is just to the next video. Linked just now to 6a
                   child: GestureDetector(
                     onTap: () {
                       Navigator.push(
                         context,
                         MaterialPageRoute(builder: (context) => const Screen6a()), // Ensure it navigates back to LandScreen
                       );
                     },

                  child: Text(
                    "Verify",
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

          // Home rock, text and link
          Positioned(
            bottom: -50.0,
            right: 100.0,
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/homerock.png',
                  width: 184.0,
                  height: 184.0,
                ),
                Positioned(
                  top: 75,
                  left: 50,
                  // link to home
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Screen5()), // Ensure it navigates back to LandScreen
                      );
                    },
                    child: Text(
                      "Home",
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
