import 'package:flutter/material.dart';
import 'landscreen.dart'; // Import the LandScreen file

// Screen 2 is the rules screen!!!

class Screen2 extends StatelessWidget {
  const Screen2({super.key});

  @override
  Widget build(BuildContext context) {
    final ScrollController _scrollController = ScrollController();

    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [
          // Large background boulder. Still needs a scroll menu for text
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
          // "Rules" Title text
          Positioned(
            top: 140,
            left: 160,
            child: Text(
              "Rules",
              style: TextStyle(
                fontFamily: 'KyivTypeTitling',
                color: const Color.fromARGB(255, 255, 255, 255),
                fontSize: 48,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationColor: Color.fromARGB(255, 255, 255, 255),
                decorationThickness: 1.0,
                // Drop shadow effect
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


          // Scrolling Rules text container
          Align(
            alignment: Alignment(0.5, -0.15),
            child: Container(
              width: 350, 
              height: 380, 
              decoration: BoxDecoration(
                color: Color.fromRGBO(255, 255, 255, 0.0),
                borderRadius: BorderRadius.circular(10.0),
              ),
              // scrollbar
              child: Scrollbar(
                controller: _scrollController,
                thumbVisibility: true,
                child: SingleChildScrollView(
                  controller: _scrollController,
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      // rule 1 text
                      Text("1. Each player starts with 30 Rock Dollars",  style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 20,
                        // Drop shadow effect
                        shadows: [
                          Shadow(
                            offset: Offset(2.0, 2.0),
                            blurRadius: 3.0,
                            color: Color.fromARGB(255, 0, 0, 0),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                      // rule 2 text
                      Text("2. If you win a game of rock, paper scissors, you win 5 Rock Dollars", style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 20,
                        // Drop shadow effect
                        shadows: [
                          Shadow(
                            offset: Offset(2.0, 2.0),
                            blurRadius: 3.0,
                            color: Color.fromARGB(255, 0, 0, 0),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                      // rule 3 text
                      Text("3. If you lose a game it will cost you 15 Rock Dollars, unless you complete a forfeit", style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 20,
                        // Drop shadow effect
                        shadows: [
                          Shadow(
                            offset: Offset(2.0, 2.0),
                            blurRadius: 3.0,
                            color: Color.fromARGB(255, 0, 0, 0),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                      // rule 4 text
                      Text("4. Forfeits are selected from the winning player’s list at random. The loser must film proof of completing the forfeit and upload it for the winner to confirm. These videos are called spools", style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 20,
                        // Drop shadow effect
                        shadows: [
                          Shadow(
                            offset: Offset(2.0, 2.0),
                            blurRadius: 3.0,
                            color: Color.fromARGB(255, 0, 0, 0),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                      // rule 5 text
                      Text("5. All spools are reviewed by the community to ensure compliance with the rules, both for losers and winners", style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 20,
                        // Drop shadow effect
                        shadows: [
                          Shadow(
                            offset: Offset(2.0, 2.0),
                            blurRadius: 3.0,
                            color: Color.fromARGB(255, 0, 0, 0),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                      // rule 6 text
                      Text("6. Failure to follow rules will result in either Rock Dollar fines or banishment from the game", style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 20,
                        // Drop shadow effect
                        shadows: [
                          Shadow(
                            offset: Offset(2.0, 2.0),
                            blurRadius: 3.0,
                            color: Color.fromARGB(255, 0, 0, 0),
                          ),
                        ],
                      ),
                    ),
                    ],
                  ),
                ),
              ),
            ),
          ),


          // Back boulder, text, and link
          Align(
            alignment: Alignment(-0.1, 1.0),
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
                  // Link to take back to main/LandScreen
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const LandScreen()), // Ensure it navigates back to LandScreen
                      );
                    },
                    child: Text(
                      "Back",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        // Drop shadow effect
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
