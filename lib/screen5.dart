import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deez_nuts_build_1/landscreen.dart';
import 'package:deez_nuts_build_1/screen7.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'screen6.dart';
import 'screen2.dart';
import 'package:deez_nuts_build_1/auth.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'database.dart';


// screen 5 is the Home (in terms of the game) screen!!!


class Screen5 extends StatefulWidget {
  final String uid;
  const Screen5({required this.uid});

  @override
  State<Screen5> createState() => _Screen5State();
}

class _Screen5State extends State<Screen5> {
  Future<Map<String, dynamic>?> getUserData() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null)  {
        DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

          if (userDoc.exists) {
            return userDoc.data() as Map<String, dynamic>;
          } else {
            print('User document does not exist');
          }
          }
          } catch (e) {
            print('Error getting user data: $e');
          }
          return null; 
      }
  
  
 

  @override
  Widget build(BuildContext context) {
    print('building screen5');
    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: FutureBuilder<Map<String, dynamic>?>(
        future: getUserData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error gettin profile data.'));
          }
          final userData = snapshot.data!;
          return Stack(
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
                'assets/images/rock_dollar.png',
                  height: 65,
                  width: 65,
                  fit: BoxFit.contain,
                 
                  ),
                ),

             Align(
              alignment: Alignment. topLeft,
             child: CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage('${userData['profilePicture']}'),
             )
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
         

        //Container containing the home text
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

            

                        // log out button
                Positioned(
                  top: 25.h,
                  left: 300.w,
                  child: TextButton.icon(
                    icon: Icon(Icons.person),
                    onPressed: () async {
                      print('logout button pressed');
                      await AuthService().signOut();
                        // need to manually navigate to landscreen, but nulling the user is successfully 
                      //happening as per debugging throughout process ie landscree buidling
                        if (context.mounted) {
                          Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => LandScreen()),
                        );
                        }
                      },
                      label: Text('logout'),
                  ),
                ),
             
   


          //Forfeit text containers
           Align(
            alignment: Alignment(-1.0, 0.4),
            child: SizedBox(
              height: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 80,
                  height: 37,
                  margin: EdgeInsets.all(30),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(10)),
                  child: const Text(
                    'Forfeit 1',
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
                  ),
               


                Padding(
                  padding: EdgeInsets.only(bottom: 0),  // Adds spacing between containers
                  ),




                Container(
                  width: 80,
                  height: 37,
                  margin: EdgeInsets.all(30),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(10)),
                  child: const Text(
                    'Forfeit 2',
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
            ),


                  Padding(
                  padding: EdgeInsets.only(bottom: 0),  // Adds spacing between containers
                  ),


                Container(
                  width: 80,
                  height: 37,
                  margin: EdgeInsets.all(30),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(10)),
                  child: const Text(
                    'Forfeit 3',
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            ),
           ),
             
          //Containers importing forfeits from Firebase
            Align(
            alignment: Alignment(0.9, 0.0),
            child: SizedBox(
             height: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                child: Container(
                  width: 172,
                  height: 61,
                  margin: EdgeInsets.all(20),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    '${userData['username']}',
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
                  ),
                ),


                 Padding(
                  padding: EdgeInsets.only(bottom: 0),  // Adds spacing between containers
                  ),




                Flexible(
                  child: Container(
                  width: 172,
                  height: 61,
                  margin: EdgeInsets.all(20),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    '${userData['forfeit1']}',
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),


                Padding(
                  padding: EdgeInsets.only(bottom: 0),  // Adds spacing between containers
                  ),




                Flexible(
                  child: Container(
                  width: 172,
                  height: 61,
                  margin: EdgeInsets.all(20),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    '${userData['forfeit2']}',
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),


                Padding(
                  padding: EdgeInsets.only(bottom: 0),  // Adds spacing between containers
                  ),


                Flexible(
                  child: Container(
                  width: 172,
                  height: 61,
                  margin: EdgeInsets.all(20),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    '${userData['forfeit3']}',
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ),
              ],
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
                        MaterialPageRoute(builder: (context) => PlayerMatching(uid: widget.uid), // Ensure it navigates back to LandScreen
                      ));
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
   

          //Rules boulder
          Align(
            alignment: Alignment(0.1, 1.0),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/homerock.png',
                  width: 125,
                  height: 78,
                ),
                Positioned(
                  top: 20,
                  left: 20,
                  // link to rules, screen 2
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Screen2()), // Ensure it navigates back to LandScreen
                      );
                    },
                    child: Text(
                      "Rules",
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
        );
       }
      )
    );
  }
}

class PlayerMatching extends StatefulWidget {
  const PlayerMatching({required this.uid});
  final String uid;

  @override
  PlayerMatchingState createState() => PlayerMatchingState();
}

class PlayerMatchingState extends State<PlayerMatching> {
  List<Map<String, dynamic>> availablePlayers = [];
  int currentIndex = 0;
  bool isLoading = true;


  @override
  void initState() {
    super.initState();
    getPlayers();
  }

  Future<void> getPlayers() async {
    final database = DatabaseService(uid: widget.uid);
    
    try {
      final players = await database.getAvailablePlayers();
      setState(() {
        availablePlayers = players;
        isLoading = false;
      });

      if (players.isEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
        _noPlayersDialog();
        });
      }
    } catch (e) {
      print('Error fetching players: $e');
    }
  }

  void acceptingMatch(String matchId) async {
    final database = DatabaseService(uid: widget.uid);
    
    try {
      await database.updateMatchResponse(matchId, 'accept');
    } catch (e) {
      print('Error accepting match: $e');
    }
  }

  //Declining a match
  void decliningMatch(String matchId, String opponentId) async {
    final database = DatabaseService(uid: widget.uid);

    try {
      await database.cancelMatch(matchId, opponentId);
      setState(() {
        currentIndex = (currentIndex + 1) % availablePlayers.length;
      });
    } catch(e) {
      print('Error declining match: $e');
    }
  }


  void _noPlayersDialog() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            content: Text('No available players. Please try again later.'),
            actions: [
              TextButton(
                child: const Text('OK'),
                onPressed: () {
                  Navigator.of(context).pop();
              }
            )
          ],
        );
      }
      );
    });
  }

  void startGame() async {

    try {
      final database = DatabaseService(uid: widget.uid);

      final opposingPlayer = availablePlayers[currentIndex];
      final opponentId = opposingPlayer['uid']; //Opponent user Id

      await database.playerIsInGame(opponentId);  //Updates Firestore for players
  

    Navigator.push(
      context,
      MaterialPageRoute(
       builder: (context) => Screen6(opponentId: opponentId),
        ),
      );
  } catch (e) {
    print('Error starting game: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error starting he game. Pleaase try again')),
  );
}
}



  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (availablePlayers.isEmpty) {
      return Scaffold(
        body: Center(child: Text('No available players at the moment')),
      );
    } 
        
  
    final opposingPlayer = availablePlayers[currentIndex];

    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: StreamBuilder<QuerySnapshot>(
        stream: DatabaseService(uid: widget.uid).listenForMatch(widget.uid),
        builder: (context, snapshot) {
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: CircularProgressIndicator());
          }
          final matchData = snapshot.data!.docs.first.data() as Map<String, dynamic>;
          final matchId = snapshot.data!.docs.isNotEmpty ? snapshot.data!.docs.first.id: null;
          final opponentId = widget.uid == matchData['player1']
            ? matchData['player2'] : matchData['player1'];

          final player1Response = matchData['player1Response'];
          final player2Response = matchData['player2Response'];

          if (player1Response == 'accept' && player2Response == 'accept') {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              startGame();
            });
          }
        
      
    
    return Stack(

      children: [
  
        CircleAvatar(
          radius: 50,
          backgroundImage: NetworkImage(opposingPlayer['profilePicture'] ?? ''),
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
         

        //Container containing the match text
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
              child: Text('Match',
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



          //Forfeit text containers
           Align(
            alignment: Alignment(-1.0, 0.4),
            child: SizedBox(
              height: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 80,
                  height: 37,
                  margin: EdgeInsets.all(30),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(10)),
                  child: const Text(
                    'Forfeit 1',
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
                  ),
               


                Padding(
                  padding: EdgeInsets.only(bottom: 0),  // Adds spacing between containers
                  ),




                Container(
                  width: 80,
                  height: 37,
                  margin: EdgeInsets.all(30),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(10)),
                  child: const Text(
                    'Forfeit 2',
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
            ),


                  Padding(
                  padding: EdgeInsets.only(bottom: 0),  // Adds spacing between containers
                  ),


                Container(
                  width: 80,
                  height: 37,
                  margin: EdgeInsets.all(30),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(10)),
                  child: const Text(
                    'Forfeit 3',
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            ),
           ),
             
          //Fofeit containers displaying forfeits
            Align(
            alignment: Alignment(0.9, 0.0),
            child: SizedBox(
             height: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                child: Container(
                  width: 172,
                  height: 61,
                  margin: EdgeInsets.all(20),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    opposingPlayer['username'] ?? 'Unknown',
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
                  ),
                ),


                 Padding(
                  padding: EdgeInsets.only(bottom: 0),  // Adds spacing between containers
                  ),




                Flexible(
                  child: Container(
                  width: 172,
                  height: 61,
                  margin: EdgeInsets.all(20),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    '${opposingPlayer['forfeit1'] ?? 'N/A'}',
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),


                Padding(
                  padding: EdgeInsets.only(bottom: 0),  // Adds spacing between containers
                  ),




                Flexible(
                  child: Container(
                  width: 172,
                  height: 61,
                  margin: EdgeInsets.all(20),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    '${opposingPlayer['forfeit2'] ?? 'N/A'}',
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),


                Padding(
                  padding: EdgeInsets.only(bottom: 0),  // Adds spacing between containers
                  ),


                Flexible(
                  child: Container(
                  width: 172,
                  height: 61,
                  margin: EdgeInsets.all(20),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    '${opposingPlayer['forfeit3'] ?? 'N/A'}',
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              ],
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
                    onTap: (matchId != null && opponentId != null)
                     ? () =>decliningMatch(matchId, opponentId)
                     : () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('No active match to decline.')),
                      );
                     },
                      
                    child: Text(
                      'Decline',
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
                    onTap: (matchId !=null && opponentId != null)
                    ? () => acceptingMatch(matchId)
                    : () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('No active match to accept.')),
                      );
                    },
                    child: Text(
                      "Accept",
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
   
          //Home boulder
          Align(
            alignment: Alignment.bottomRight,
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/homerock.png',
                  width: 125,
                  height: 78,
                ),
                Positioned(
                  top: 20,
                  left: 20,
                  // link to rules, screen 2
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Screen5(uid: widget.uid)), // May need to be Navigate.pop() instead 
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
        );
       }
       )
    );
   }
  }


