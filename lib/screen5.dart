// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deez_nuts_build_1/landscreen.dart';
import 'package:deez_nuts_build_1/screen6_start_countdown.dart';
import 'package:deez_nuts_build_1/screen7.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'screen2.dart';
import 'package:deez_nuts_build_1/auth.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:deez_nuts_build_1/game_components/game_count_down.dart';
import 'package:deez_nuts_build_1/game_components/rock_dollars.dart';
import 'database.dart';

// screen 5 is the Home (in terms of the game) screen!!!

class Screen5 extends StatefulWidget {
  final String uid;
  const Screen5({super.key, required this.uid});

  @override
  State<Screen5> createState() => _Screen5State();
}

class _Screen5State extends State<Screen5> {
  late DatabaseService database;
  late PlayerMatchingLogic playerLogic;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    playerLogic = PlayerMatchingLogic(uid: widget.uid, onLoadingChange: (isLoadingState){
      safeSetState(() => isLoading = isLoadingState);
    },
    );
    getUserData();
  }

  void safeSetState(VoidCallback callback) {
  if (mounted) {
    setState(callback);
  }
}


  Future<Map<String, dynamic>?> getUserData() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        DocumentSnapshot userDoc = await FirebaseFirestore.instance
            .collection('player profiles')
            .doc(user.uid)
            .get();

        if (userDoc.exists) {
          return userDoc.data() as Map<String, dynamic>;
        } else {
          print('User document does not exist');
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('User profile not found')));
        }
      }
    } catch (e) {
      print('Error getting user data: $e');
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error loading profile data')));
    }
    return null;
  }

 

  @override
  Widget build(BuildContext context) {
    int rockDollarTotal = 30;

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
                return Center(child: Text('Error getting profile data: ${snapshot.error}'));
              }
              if (!snapshot.hasData || snapshot.data == null) {
                return Center(child: Text('No profile data available.'));
              }
              final userData = snapshot.data!;
              if (userData['username'] == null) {
                return Center(child: Text('Username not found.'));
              }
              return Stack(
                children: [
                  // Rock dollar currency widget
                  Container(
                    alignment: Alignment.topLeft,
                    width: 115.w,
                    height: 60.h,
                    margin: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                        color: const Color(0xFFA0A9B2),
                        borderRadius: BorderRadius.circular(15)),
                    child: Row(
                      children: [
                        Image.asset(
                      'assets/images/rock_dollar.png',
                      height: 55,
                      width: 55,
                      fit: BoxFit.contain,
                    ),
                    Flexible(
                    child: Text('${userData['rockDollars']}',
                    style: TextStyle(
                      fontFamily: 'KyivTypeTitling',
                      color: Colors.white,
                      fontSize: 30,
                    )
                    ),
                    ),
                    ], 
                    ),
                    ),
                      
                  
                  
                



                  // large background boulder
                  Align(
                    alignment: Alignment(1.0, -0.8),
                    child: SizedBox(
                      width: 1.sw + 100,
                      height: 700.h,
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
                      width: 430.w,
                      height: 115.h,
                      alignment: Alignment.center,
                      margin: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                          color: const Color(0xFFD9D9D9),
                          borderRadius: BorderRadius.circular(15)),
                      child: Text(
                        'Home',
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
                      style: TextButton.styleFrom(
                        foregroundColor: Color.fromARGB(255, 255, 255, 255),
                      ),
                      icon: Icon(Icons.person),
                    

                      onPressed: () async {
                        print('logout button pressed');
                        await AuthService().signOut();
                        // need to manually navigate to landscreen, but nulling the user is successfully
                        //happening as per debugging throughout process ie landscree buidling
                        if (context.mounted) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => LandScreen()),
                          );
                        }
                      },
                      label: Text('Logout',
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: Color.fromARGB(255, 255, 255, 255),
                        fontWeight: FontWeight.bold,

                      ),
                      ),
                    ),
                  ),



                      Container(
                        alignment: Alignment.center,
                         child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                                Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Container(
                                    width: 120.w,
                                    height: 120.h,
                                    alignment: Alignment.center,
                                    child: CircleAvatar(
                                      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
                                      radius: 50,
                                      
                                      backgroundImage: userData['profilePictureUrl'] != null && userData['profilePictureUrl'].isNotEmpty
                                          ? NetworkImage(userData['profilePictureUrl'])
                                          : AssetImage('assets/images/boulder_link_sc1.png')
                                              as ImageProvider,
                                    )),

                            Container(
                              width: 1.w,
                            ),

                            Align(
                                  child: Container(
                                    width: 200.w,
                                    height: 61.h,
                                    margin: EdgeInsets.only(right: 27.0),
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
                              ],
                            ),
                            

                     SizedBox(height: 1), 



                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Align(
                              alignment: Alignment(0.0, 0.3),
                              child: Container(
                                  width: 90.w,
                                  height: 37.h,
                                  margin: EdgeInsets.all(5),
                                  padding: EdgeInsets.zero,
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
                            ),

                              
                              Container(
                                    width: 200.w,
                                    height: 61.h,
                                    margin: EdgeInsets.all(10),
                                    padding: EdgeInsets.zero,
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
                                ],
                              ),


                  Padding(
                    padding: EdgeInsets.only(
                      bottom: 0)), // Adds spacing between containers

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                            Container(
                                  width: 90.w,
                                  height: 37.h,
                                  margin: EdgeInsets.all(5),
                                  padding: EdgeInsets.zero,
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

                              
                              Container(
                                    width: 200.w,
                                    height: 61.h,
                                    margin: EdgeInsets.all(5),
                                    padding: EdgeInsets.zero,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        color: const Color(0xFFD9D9D9),
                                        borderRadius: BorderRadius.circular(10)),
                                    child: Text(
                                      '${userData['forfeit2']}',
                                      style: TextStyle(
                                        fontFamily: 'KyivTypeTitling',
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                            ],
                          ),


                          Padding(
                              padding: EdgeInsets.only(
                              bottom: 0), // Adds spacing between containers
                                ),

                          
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Container(
                                      width: 90.w,
                                      height: 37.h,
                                      margin: EdgeInsets.all(10),
                                      padding: EdgeInsets.zero,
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

                                Container(
                                    width: 200.w,
                                    height: 61.h,
                                    margin: EdgeInsets.all(5),
                                    padding: EdgeInsets.zero,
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
                            
                                  ],
                                ),
                            ],
                           ),
                      ),
            
                 



                  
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
                                          MaterialPageRoute(
                                              builder: (context) => const Screen7()),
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
                                    child: ElevatedButton(
                                      onPressed:
                                      () async {
                                        try {
                                          await playerLogic.updatingPlayerStatus(
                                              widget.uid, 'online', true);
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) => PlayerMatching(
                                                    uid: widget.uid,
                                                    startFetching: true,
                                                    ),
                                                    ),
                                          );
                                        } catch (e) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Error starting matchmaking: $e')));
                                        }
                                      },
                                       style: ElevatedButton.styleFrom(
                                       backgroundColor: Colors.transparent,
                                       shadowColor: Colors.transparent,
                                       padding: EdgeInsets.zero),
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
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const Screen2()), // Ensure it navigates back to LandScreen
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
                ]
     );
            }
        )
    );
    }

              }
            
            


class PlayerMatchingLogic {
  final String uid;
  final Function(bool) onLoadingChange;
  PlayerMatchingLogic({required this.uid, required this.onLoadingChange});


  //Fetching all available players
  Future<List<Map<String, dynamic>>> getAvailablePlayers(String currentUid) async {
  if (currentUid.isEmpty) {
    print('Error: currentUid is empty');
    return [];
  }

  onLoadingChange(true);

  try {
    final snapshot = await FirebaseFirestore.instance
        .collection('player profiles')
        .where('status', isEqualTo: 'online')
        .where('isAvailable', isEqualTo: true)
        .where('isSearching', isEqualTo: true)
        .where(FieldPath.documentId, isNotEqualTo: currentUid)
        .get();

   final players = snapshot.docs.map((doc) {
      final data = doc.data();
      data['uid'] = doc.id;
      print('Fetched Player: Username ${data['username']}, UID: ${data['uid']}, isAvailable: ${data['isAvailable']}, status: ${data['status']}');
      return data;
    }).toList();

    print('Fetched players count: ${players.length}');
   

    return players; 
  } catch (e) {
    print('Error fetching players: $e');
    return [];
  } finally{
    onLoadingChange(false);
  }
}

Future<Map<String, dynamic>?> checkForMatchInvitation(String uid) async {
  try {
    // Check for matches where this player is invited (player2)
    final pendingMatches = await FirebaseFirestore.instance
        .collection('matchingRoom')
        .where('player2', isEqualTo: uid)
        .where('status', isEqualTo: 'pending')
        .get();

    if (pendingMatches.docs.isNotEmpty) {
      final matchData = pendingMatches.docs.first.data();
      matchData['id'] = pendingMatches.docs.first.id;
      return matchData;
    }

    return null;
  } catch (e) {
    print('Error checking for match invitation: $e');
    return null;
  }
}


  //Updating players status
  Future<bool> updatingPlayerStatus(String uid, String status, bool isAvailable) async {
     if (uid.isEmpty) {
      print('Error: uid is empty when updating player status');
      return false;
    }

    try {
      await FirebaseFirestore.instance
      .collection('player profiles')
      .doc(uid)
      .update({
        'status': status,
        'isAvailable': isAvailable,
        'lastActive': FieldValue.serverTimestamp(),
      });
      print('Successfully updated player status for $uid to $status, isAvailable: $isAvailable');
      return true;
    } catch (e) {
      print('Error updating player status: $e');
      return false;
    }
  }



  //Updates whether player accepts or declines
  Future<bool> updateMatchResponse(String matchId, String response) async {
     if (matchId.isEmpty) {
      print('Error: matchId is empty when updating match response');
      return false;
    }

    try {
      final matchRef =
          FirebaseFirestore.instance
          .collection('matchingRoom')
          .doc(matchId);

      final matchSnapshot = await matchRef.get();

       if (!matchSnapshot.exists) {
        print('Match does not exist: $matchId');
        return false;
      }

      final matchData = matchSnapshot.data() as Map<String, dynamic>;
      final responseField =
          matchData['player1'] == uid ? 'player1Response' : 'player2Response';

      await matchRef.update({
        responseField: response,
      });

      print('Match response updated: $response for match: $matchId');
      return true;
    } catch (e) {
      print('Error updating match response: $e');
      return false;
    }
  }
}


class   PlayerMatching extends StatefulWidget {
  final String uid;
  final bool startFetching;
  PlayerMatching({required this.uid, this.startFetching = false});

  @override
  PlayerMatchingState createState() => PlayerMatchingState();
}

class PlayerMatchingState extends State<PlayerMatching> {
  BuildContext? _activeDialogContext; // Define _activeDialogContext
  List<Map<String, dynamic>> availablePlayers = [];
  int currentIndex = 0;
  bool isLoading = false;
  late PlayerMatchingLogic playerLogic;
  bool isAccepting = false;
  bool dialogShown = false;
  bool isFetchingPlayers = false;
  bool bothPlayersConfirmed = false;
  late StreamSubscription<QuerySnapshot> matchStreamSubscription;
  late StreamSubscription<QuerySnapshot> playerStreamSubscription;
  StreamSubscription<DocumentSnapshot>? _waitingListener;
  BuildContext? _mainContext;


 

 @override
void didChangeDependencies() {
  super.didChangeDependencies();
  _mainContext = context;
}

  @override
  void initState() {
    super.initState();
    playerLogic = PlayerMatchingLogic(uid: widget.uid,
    onLoadingChange: (isLoadingState) {
      safeSetState(() => isLoading = isLoadingState);
      },
    );
    setupListeners();
    checkBothSideMatches();
    if (widget.startFetching) {
      delayedPlayerSearch();
    } else {
    getPlayers();
  }
  checkPendingMatchInvitations();
}



void checkPendingMatchInvitations() {
  print('Checking for pending match invitations...');

  // First check for matches where you're player2
  FirebaseFirestore.instance
    .collection('matchingRoom')
    .where('player2', isEqualTo: widget.uid)
    .where('status', isEqualTo: 'pending')
    .get()
    .then((snapshot) {
      if (snapshot.docs.isNotEmpty && mounted) {
        print('Found pending match invitation as player2');
        final matchData = snapshot.docs.first.data();
        final matchId = snapshot.docs.first.id;
        final opponentId = matchData['player1'];

        // Show match dialog for pending invitation
        handlePendingMatch(matchId, opponentId);
      } else {
        // If no matches as player2, check for matches as player1
        FirebaseFirestore.instance
          .collection('matchingRoom')
          .where('player1', isEqualTo: widget.uid)
          .where('status', isEqualTo: 'pending')
          .get()
          .then((p1Snapshot) {
            if (p1Snapshot.docs.isNotEmpty && mounted) {
              print('Found pending match invitation as player1');
              final matchData = p1Snapshot.docs.first.data();
              final matchId = p1Snapshot.docs.first.id;
              final opponentId = matchData['player2'];

              // Show match dialog or waiting dialog based on state
              handlePendingMatch(matchId, opponentId);
            } else {
              print('No pending match invitations found');
              // Continue with normal flow
              if (widget.startFetching) {
                delayedPlayerSearch();
              }
            }
          });
      }
    })
    .catchError((error) {
      print('Error checking pending match invitations: $error');
    });
}


void dismissActiveDialog() {
  if (_activeDialogContext != null && mounted) {
    try {
      Navigator.of(_activeDialogContext!).pop();
    } catch (e) {
      print('Error dismissing dialog: $e');
      // Fallback to main context if needed
      if (_mainContext != null) {
        try {
          Navigator.of(_mainContext!).pop();
        } catch (e) {
          print('Fallback dialog dismissal error: $e');
        }
      }
    } finally {
      _activeDialogContext = null;
    }
  }
}



void handlePendingMatch(String matchId, String opponentId) {
  // Get opponent details
  FirebaseFirestore.instance
    .collection('player profiles')
    .doc(opponentId)
    .get()
    .then((opponentDoc) {
      if (opponentDoc.exists && mounted) {
        final opponentData = opponentDoc.data() as Map<String, dynamic>;
        
        // Show match dialog
        _matchingScreenDialog(
          this,
          context,
          opponentData,
          matchId,
          opponentId,
          widget.uid
        );
      }
    });
}



Future<void> checkBothSideMatches() async {
  try {
    print('Checking matches from both sides...');
    
    // Get all pending matches where this user is involved
    final asPlayer1 = await FirebaseFirestore.instance
      .collection('matchingRoom')
      .where('player1', isEqualTo: widget.uid)
      .where('status', isEqualTo: 'pending')
      .get();
      
    final asPlayer2 = await FirebaseFirestore.instance
      .collection('matchingRoom')
      .where('player2', isEqualTo: widget.uid)
      .where('status', isEqualTo: 'pending')
      .get();
      
    print('Found ${asPlayer1.docs.length} matches as player1, ${asPlayer2.docs.length} matches as player2');
    

    for (final doc in asPlayer2.docs) {
      final data = doc.data();
      if (data['player1Response'] == 'accept' && data['player2Response'] == null) {
        print('Found match awaiting our response: ${doc.id}');
        final opponentId = data['player1'];
        
        // Get opponent info and show dialog
        final opponentDoc = await FirebaseFirestore.instance
          .collection('player profiles')
          .doc(opponentId)
          .get();
          
        if (opponentDoc.exists && mounted) {
          final opponentData = opponentDoc.data() as Map<String, dynamic>;
          
          // Show match dialog
          _matchingScreenDialog(
            this,
            context,
            opponentData,
            doc.id,
            opponentId,
            widget.uid
          );
          return; // Handle one match at a time
        }
      }
    }
    
    // Check if anyone has responded to our matches
    for (final doc in asPlayer1.docs) {
      final data = doc.data();
      if (data['player1Response'] == 'accept') {
        print('Found our match awaiting response: ${doc.id}');
        final opponentId = data['player2'];
        
        if (data['player2Response'] == 'accept') {
          print('Both players accepted - starting game');
          startGame(opponentId);
          return;
        } else if (data['player2Response'] == null) {
          print('Still waiting for response');
          showWaitingForResponseDialog(doc.id, opponentId);
          return;
        }
      }
    }
  } catch (e) {
    print('Error checking both side matches: $e');
  }
}

  void setupListeners() {
    // Listen for match updates
    matchStreamSubscription = listenForMatch(widget.uid).listen((snapshot) {
      if (snapshot.docs.isNotEmpty) {
        final matchData = snapshot.docs.first.data() as Map<String, dynamic>;
        final matchId = snapshot.docs.first.id;
        handleMatchUpdate(matchId, matchData);
      }
    }, onError: (error) {
      print('Error in match listener: $error');
    });
    
    // Listen for player updates
    playerStreamSubscription = listenForAvailablePlayers().listen((snapshot) {
      
      if (!isFetchingPlayers) {
        refreshAvailablePlayers();
      }
    }, onError: (error) {
      print('Error in player listener: $error');
    });
  }

   void handleMatchUpdate(String matchId, Map<String, dynamic> matchData) {
    
    print('handleMatchUpdate called for match: $matchId with data: $matchData');

    final opponentId = widget.uid == matchData['player1'] ? matchData['player2'] : matchData['player1'];
    final player1Response = matchData['player1Response'];
    final player2Response = matchData['player2Response'];

    print('handleMatchUpdate determining state: player1Response=$player1Response, player2Response=$player2Response');
    
    // Explicitly handle null values
    if (player1Response == null || player2Response == null) {
      print('One or both players have not responded yet. Waiting for responses...');
      return;
    }
    
    if (player1Response == 'accept' && player2Response == 'accept') {
      print('Both players accepted! Navigating to gameplay.');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        print('Calling startGame with opponentId=$opponentId');
        startGame(opponentId);
        
      });
    } else if (player1Response == 'decline' || player2Response == 'decline') {
      print('One player declined the match');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        safeSetState(() => dialogShown = false);
        _noPlayersDialog();
      });
    } else {
      print('Unexpected state: player1Response=$player1Response, player2Response=$player2Response');
    }
  }
        
@override
void dispose() {
  // Reset player status when leaving the screen
  FirebaseFirestore.instance
    .collection('player profiles')
    .doc(widget.uid)
    .update({
      'isSearching': false,
      'status': 'offline',
      'isAvailable': false,
    }).then((_) {
      print('Player status reset when leaving matchmaking');
    }).catchError((e) {
      print('Error resetting player status: $e');
    });
    
  // Cancel all active listeners
  matchStreamSubscription.cancel();
  playerStreamSubscription.cancel();
  _waitingListener?.cancel();
  
  super.dispose();
}

void safeSetState(VoidCallback callback) {
    if (mounted) {
      setState(callback);
    }
  }

  
  void _noPlayersDialog() async {
    if (dialogShown || !mounted) return;

    safeSetState(() {
       dialogShown = true;
       isFetchingPlayers = false;
       isLoading = false;
  });

    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            title: Text('No Available Players'),
            content: Text('No available players. Please try again later.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(_mainContext!).pop();
                  Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Screen5(uid: widget.uid)),
                );
              },
              child: const Text('Back to Home'),
              ),
              TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                safeSetState(() {
                  dialogShown = false;
                });
                delayedPlayerSearch();
              },
              child: const Text('Retry'),
            ),
          ],
        );
      },
    );
  }

  void logState(String method, String message) {
  print('[$method] $message');
}


void updateFirestorePlayerProfile(String uid, Map<String, dynamic> updates) async {
  try {
    await FirebaseFirestore.instance
        .collection('player profiles')
        .doc(uid)
        .update(updates);
        
    print('Successfully updated player profile: $uid with $updates');
  } catch (e) {
    print('Error updating player profile: $e');
  }
}

Future<List<Map<String, dynamic>>> getPlayers() async {
  if (isFetchingPlayers) {
    print('Skipping redundant getPlayers call');
    return [];
  }

  isFetchingPlayers = true;
  print('Starting to fetch players...');

  try {
    print('QUERY FOR PLAYERS WHERE isSearching = true ONLY');
    
    
    final querySnapshot = await FirebaseFirestore.instance
        .collection('player profiles')
        .where('isSearching', isEqualTo: true)
        .get();
    
    final players = querySnapshot.docs
        .where((doc) => doc.id != widget.uid) // Filter out the current user
        .map((doc) {
          final data = doc.data();
          data['uid'] = doc.id;
          print('Found player: ${data['username']}, UID: ${doc.id}, isSearching: ${data['isSearching']}');
          return data;
        })
        .toList();

    print('Available players found: ${players.length}');

    safeSetState(() {
      availablePlayers = players;
      isLoading = false;
    });

    if (players.isEmpty) {
      print('No players found. Showing dialog.');
      _noPlayersDialog();
    } else if (!dialogShown && mounted) {
      safeSetState(() => dialogShown = true);
      _matchingScreenDialog(
        this,
        context,
        players[0],
        null,
        players[0]['uid'],
        widget.uid
      );
    }

    return players;
  } catch (e) {
    print('Error during getPlayers: $e');
    safeSetState(() {
      isLoading = false;
      availablePlayers = [];
    });

    if (mounted && !dialogShown) {
      _noPlayersDialog();
    }

    return [];
  } finally {
    isFetchingPlayers = false;
  }
}


Future<bool> acceptExistingMatch(String matchId, String opponentId) async {
  print('Accepting existing match: $matchId with opponent: $opponentId');
  try {
    // First check if match exists
    final matchDoc = await FirebaseFirestore.instance
      .collection('matchingRoom')
      .doc(matchId)
      .get();
      
    if (!matchDoc.exists) {
      print('Match does not exist: $matchId');
      return false;
    }

    final matchData = matchDoc.data() as Map<String, dynamic>;
    
    // Check if the other player has already declined
    final isPlayer1 = widget.uid == matchData['player1'];
    final otherResponseField = isPlayer1 ? 'player2Response' : 'player1Response';
    
    if (matchData[otherResponseField] == 'decline') {
      print('Other player already declined the match');
      _noPlayersDialog();
      return false;
    }
    
    // Determine which player we are
    final responseField = isPlayer1 ? 'player1Response' : 'player2Response';

    // Update our response to accept regardless of opponent status
    await FirebaseFirestore.instance
      .collection('matchingRoom')
      .doc(matchId)
      .update({
        responseField: 'accept',
      });
    print('Successfully accepted match: $matchId');

    // Get the updated match
    final updatedMatchDoc = await FirebaseFirestore.instance
      .collection('matchingRoom')
      .doc(matchId)
      .get();
      
    if (!updatedMatchDoc.exists) {
      print('Match disappeared after accepting');
      return false;
    }
    
    final updatedData = updatedMatchDoc.data() as Map<String, dynamic>;

    // Check if other player has already accepted
    if (updatedData[otherResponseField] == 'accept') {
      print('Both players accepted! Starting game...');
      
      // Update match status
      await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .update({
          'status': 'confirmed',
        });
        
      // Update both players to in-game
      await Future.wait([
        FirebaseFirestore.instance
          .collection('player profiles')
          .doc(widget.uid)
          .update({
            'status': 'in-game',
            'isAvailable': false,
            'isSearching': false,
          }),
        FirebaseFirestore.instance
          .collection('player profiles')
          .doc(opponentId)
          .update({
            'status': 'in-game',
            'isAvailable': false,
            'isSearching': false,
          })
      ]);
      
      // Start game
      startGame(opponentId);
      return true;
    } else {
      // Wait for other player
      print('Waiting for other player to accept');
      waitForMatchResponse(matchId, opponentId);
      return true;
    }
  } catch (e) {
    print('Error accepting match: $e');
    return false;
  }
}


Future<void> handleMatchAcceptance(String matchId, String opponentId) async {
  print('Starting match acceptance for match: $matchId with opponent: $opponentId');
  
  try {

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text('Processing...'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('Processing your response...'),
          ],
        ),
      ),
    );
    

    final matchDoc = await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .get();
    
    if (!matchDoc.exists) {
      print('Match does not exist: $matchId');
      if (Navigator.of(context).canPop()) Navigator.pop(context);
      _noPlayersDialog();
      return;
    }
    
    final matchData = matchDoc.data() as Map<String, dynamic>;
    final isPlayer1 = widget.uid == matchData['player1'];
    final responseField = isPlayer1 ? 'player1Response' : 'player2Response';
    

    await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .update({
          responseField: 'accept',
        });
    
    print('Updated match response to accept');
    
 
    final updatedMatchDoc = await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .get();
    
    if (!updatedMatchDoc.exists) {
      print('Match disappeared');
      if (Navigator.of(context).canPop()) Navigator.pop(context);
      _noPlayersDialog();
      return;
    }
    
    final updatedMatchData = updatedMatchDoc.data() as Map<String, dynamic>;
    final otherResponseField = isPlayer1 ? 'player2Response' : 'player1Response';
    
  
    if (updatedMatchData[otherResponseField] == 'accept') {
      print('BOTH PLAYERS ACCEPTED - STARTING GAME');
      
      // Update match status to confirmed
      await FirebaseFirestore.instance
          .collection('matchingRoom')
          .doc(matchId)
          .update({
            'status': 'confirmed',
          });
      
      // Set both players as in-game
      await Future.wait([
        FirebaseFirestore.instance
            .collection('player profiles')
            .doc(widget.uid)
            .update({
              'status': 'in-game',
              'isAvailable': false,
            }),
        FirebaseFirestore.instance
            .collection('player profiles')
            .doc(opponentId)
            .update({
              'status': 'in-game',
              'isAvailable': false,
            })
      ]);
      
      // Close loading dialog
      if (Navigator.of(context).canPop()) Navigator.pop(context);
      
      // Start game
      startGame(opponentId);
    }

    else {
      // Close loading dialog
      if (Navigator.of(context).canPop()) Navigator.pop(context);
      
      // Show waiting dialog
      _showWaitingDialog(matchId, opponentId);
    }
  } catch (e) {
    print('Error handling match acceptance: $e');
    if (Navigator.of(context).canPop()) Navigator.pop(context);
    _noPlayersDialog();
  }
}



void _showWaitingDialog(String matchId, String opponentId) {
  print('Showing waiting dialog for match: $matchId');
  
  // Cancel any existing listener
  _waitingListener?.cancel();
  
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) {
      // Create a new listener for match updates
      _waitingListener = FirebaseFirestore.instance
          .collection('matchingRoom')
          .doc(matchId)
          .snapshots()
          .listen(
            (snapshot) {
              if (!snapshot.exists) {
                print('Match document no longer exists');
                Navigator.of(dialogContext).pop();
                _noPlayersDialog();
                return;
              }
              
              final data = snapshot.data() as Map<String, dynamic>;
              
              // Check player responses
              final player1Accepted = data['player1Response'] == 'accept';
              final player2Accepted = data['player2Response'] == 'accept';
              
              print('Player 1 Accepted: $player1Accepted');
              print('Player 2 Accepted: $player2Accepted');
              
              // If both players have accepted, start game
              if (player1Accepted && player2Accepted) {
                print('BOTH PLAYERS ACCEPTED - STARTING GAME');
                
                // Cancel listener to prevent multiple callbacks
                _waitingListener?.cancel();
                _waitingListener = null;
                
                // Update match status to confirmed
                FirebaseFirestore.instance
                    .collection('matchingRoom')
                    .doc(matchId)
                    .update({
                      'status': 'confirmed',
                    }).then((_) {
                      return Future.wait([
                        FirebaseFirestore.instance
                            .collection('player profiles')
                            .doc(widget.uid)
                            .update({
                              'status': 'in-game',
                              'isAvailable': false,
                            }),
                        FirebaseFirestore.instance
                            .collection('player profiles')
                            .doc(opponentId)
                            .update({
                              'status': 'in-game',
                              'isAvailable': false,
                            })
                      ]);
                    }).then((_) {
                      // Close waiting dialog
                      Navigator.of(dialogContext).pop();
                      
                      // Start game
                      startGame(opponentId);
                    }).catchError((e) {
                      print('Error updating status after match accepted: $e');
                      Navigator.of(dialogContext).pop();
                      _noPlayersDialog();
                    });
              }
              // If other player declined, show no players dialog
              else if (data['player1Response'] == 'decline' || data['player2Response'] == 'decline') {
                print('Match declined by a player');
                
                _waitingListener?.cancel();
                _waitingListener = null;
                
                Navigator.of(dialogContext).pop();
                _noPlayersDialog();
              }
            },
            onError: (error) {
              print('Error in match listener: $error');
              Navigator.of(dialogContext).pop();
              _noPlayersDialog();
            },
          );
      
      // Build the waiting dialog UI
      return AlertDialog(
        title: Text('Waiting for Response'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('Waiting for the other player to respond...'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              // Cancel waiting and decline match
              _waitingListener?.cancel();
              _waitingListener = null;
              
              Navigator.of(dialogContext).pop();
              
              // Update response to decline
              FirebaseFirestore.instance
                  .collection('matchingRoom')
                  .doc(matchId)
                  .get()
                  .then((doc) {
                    if (doc.exists) {
                      final data = doc.data() as Map<String, dynamic>;
                      final isPlayer1 = widget.uid == data['player1'];
                      final responseField = isPlayer1 ? 'player1Response' : 'player2Response';
                      
                      return FirebaseFirestore.instance
                          .collection('matchingRoom')
                          .doc(matchId)
                          .update({
                            responseField: 'decline',
                          });
                    }
                  })
                  .then((_) {
                    _noPlayersDialog();
                  })
                  .catchError((e) {
                    print('Error cancelling wait: $e');
                    _noPlayersDialog();
                  });
            },
            child: Text('Cancel'),
          ),
        ],
      );
    },
  ).then((_) {
    // Clean up the listener when the dialog is closed
    _waitingListener?.cancel();
    _waitingListener = null;
  });
}


void showEnhancedWaitingDialog(String matchId, String opponentId) {
  if (dialogShown) return;
  
  print('Showing waiting dialog for match: $matchId');
  
  // Cancel any existing listener
  _waitingListener?.cancel();
  
  safeSetState(() {
    dialogShown = true;
    bothPlayersConfirmed = false; // Reset the confirmation flag
  });
  
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      _activeDialogContext = dialogContext;
      
      // Set up listener for match updates
      _waitingListener = FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .snapshots()
        .listen(
          (snapshot) {
            if (!snapshot.exists) {
              print('Match document no longer exists');
              _waitingListener?.cancel();
              _waitingListener = null;
              if (Navigator.canPop(dialogContext)) {
                Navigator.pop(dialogContext);
              }
              _noPlayersDialog();
              return;
            }
            
            final data = snapshot.data() as Map<String, dynamic>;
            print('Match data update: $data');
            
            
            if (data['player1Response'] == 'accept' && data['player2Response'] == 'accept') {
              print('Both players accepted! Starting game...');
              
              _waitingListener?.cancel();
              _waitingListener = null;
              
              // Update match status
              FirebaseFirestore.instance
                .collection('matchingRoom')
                .doc(matchId)
                .update({'status': 'confirmed'})
                .then((_) {
                  // Update both players' status
                  return Future.wait([
                    FirebaseFirestore.instance
                      .collection('player profiles')
                      .doc(widget.uid)
                      .update({
                        'status': 'in-game',
                        'isAvailable': false,
                        'isSearching': false,
                      }),
                    FirebaseFirestore.instance
                      .collection('player profiles')
                      .doc(opponentId)
                      .update({
                        'status': 'in-game',
                        'isAvailable': false,
                        'isSearching': false,
                      })
                  ]);
                })
                .then((_) {
                  // Set the confirmed flag
                  bothPlayersConfirmed = true;
                  
                  // Close waiting dialog
                  if (Navigator.canPop(dialogContext)) {
                    Navigator.pop(dialogContext);
                  }
                  
                  // Start game with slight delay
                  Future.delayed(Duration(milliseconds: 800), () {
                    if (mounted) {
                      startGame(opponentId);
                    }
                  });
                })
                .catchError((error) {
                  print('Error starting game: $error');
                  if (Navigator.canPop(dialogContext)) {
                    Navigator.pop(dialogContext);
                  }
                  _noPlayersDialog();
                });
            }
            // Check if either player declined
            else if (data['player1Response'] == 'decline' || data['player2Response'] == 'decline') {
              print('Match declined by a player');
              
              _waitingListener?.cancel();
              _waitingListener = null;
              
              if (Navigator.canPop(dialogContext)) {
                Navigator.pop(dialogContext);
              }
              
              // Reset player statuses
              Future.wait([
                FirebaseFirestore.instance
                  .collection('player profiles')
                  .doc(widget.uid)
                  .update({
                    'status': 'online',
                    'isAvailable': true,
                    'isSearching': false,
                    'matchedWith': null,
                  }),
                FirebaseFirestore.instance
                  .collection('player profiles')
                  .doc(opponentId)
                  .update({
                    'status': 'online',
                    'isAvailable': true,
                    'isSearching': false,
                    'matchedWith': null,
                  })
              ]).then((_) {
                _noPlayersDialog();
              });
            }
            // Otherwise continue waiting
          },
          onError: (error) {
            print('Error in match listener: $error');
            if (Navigator.canPop(dialogContext)) {
              Navigator.pop(dialogContext);
            }
            _noPlayersDialog();
          },
        );
        
      return WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          title: Text('Waiting for Response'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 20),
              Text('Waiting for the other player to respond...'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => handleCancelWaiting(dialogContext, matchId, opponentId),
              child: Text('Cancel'),
            ),
          ],
        ),
      );
    },
  ).then((_) {
    _activeDialogContext = null;
    
    // Clean up listener when dialog is closed
    _waitingListener?.cancel();
    _waitingListener = null;
    
    if (mounted) {
      safeSetState(() {
        dialogShown = false;
      });
    }
  });
}

Future<void> handleCancelWaiting(BuildContext dialogContext, String matchId, String opponentId) async {
  try {
    // Cancel listener
    _waitingListener?.cancel();
    _waitingListener = null;
    
    // Close dialog
    if (Navigator.canPop(dialogContext)) {
      Navigator.pop(dialogContext);
    }
    
    // Decline match
    final matchDoc = await FirebaseFirestore.instance
      .collection('matchingRoom')
      .doc(matchId)
      .get();
      
    if (matchDoc.exists) {
      final data = matchDoc.data() as Map<String, dynamic>;
      final isPlayer1 = widget.uid == data['player1'];
      final responseField = isPlayer1 ? 'player1Response' : 'player2Response';
      
      // Update response to decline
      await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .update({
          responseField: 'decline',
        });
    }
    
    // Reset player statuses
    await Future.wait([
      FirebaseFirestore.instance
        .collection('player profiles')
        .doc(widget.uid)
        .update({
          'status': 'online',
          'isAvailable': true,
          'isSearching': false,
          'matchedWith': null,
        }),
      FirebaseFirestore.instance
        .collection('player profiles')
        .doc(opponentId)
        .update({
          'status': 'online',
          'isAvailable': true,
          'isSearching': false,
          'matchedWith': null,
        })
    ]);
    
    _noPlayersDialog();
  } catch (e) {
    print('Error cancelling wait: $e');
    _noPlayersDialog();
  }
}

Future<void> delayedPlayerSearch() async {
  safeSetState(() {
    isLoading = true;
  });
  
  try {
    print('Setting player as actively searching');
    
    // Set the player as actively searching
    await FirebaseFirestore.instance
        .collection('player profiles')
        .doc(widget.uid)
        .update({
          'isSearching': true,  // CRITICAL: This is what makes a player appear in search results
          'status': 'online',
          'isAvailable': true,
          'lastActive': FieldValue.serverTimestamp(),
        });
    
    print('Player marked as actively searching');
    
    // Wait briefly
    await Future.delayed(Duration(seconds: 1));
    
    // Search for players
    if (mounted) {
      getPlayers();
    }
  } catch (e) {
    print('Error in delayed player search: $e');
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error finding players: $e')),
      );
    }
  }
}


Future<bool> newMatch(String opponentId) async {
  safeSetState(() => isLoading = true);

  try {
    // Clean up any existing matches for this user
    await cleanupStaleMatches();

    // Try to find an existing pending match between these players
    final existingMatchesQuery = await FirebaseFirestore.instance
        .collection('matchingRoom')
        .where('status', isEqualTo: 'pending')
        .where('player1', whereIn: [widget.uid, opponentId])
        .where('player2', whereIn: [widget.uid, opponentId])
        .get();

    // If an existing match is found, use that
    if (existingMatchesQuery.docs.isNotEmpty) {
      final matchDoc = existingMatchesQuery.docs.first;
      final matchId = matchDoc.id;
      final matchData = matchDoc.data();

      print('Found existing pending match: $matchId');
      print('Existing match data: $matchData');

      // Determine which player we are
      final isPlayer1 = matchData['player1'] == widget.uid;
      final responseField = isPlayer1 ? 'player1Response' : 'player2Response';

      // Update our response to accept
      await FirebaseFirestore.instance
          .collection('matchingRoom')
          .doc(matchId)
          .update({
        responseField: 'accept',
      });

      // Check if both players have accepted
      final updatedMatchDoc = await FirebaseFirestore.instance
          .collection('matchingRoom')
          .doc(matchId)
          .get();
      
      final updatedMatchData = updatedMatchDoc.data()!;
      final player1Response = updatedMatchData['player1Response'];
      final player2Response = updatedMatchData['player2Response'];

      if (player1Response == 'accept' && player2Response == 'accept') {
        print('Both players accepted! Starting game...');

        // Update match status
        await FirebaseFirestore.instance
            .collection('matchingRoom')
            .doc(matchId)
            .update({'status': 'confirmed'});

        // Update player statuses
        await Future.wait([
          FirebaseFirestore.instance
              .collection('player profiles')
              .doc(widget.uid)
              .update({
            'status': 'in-game',
            'isAvailable': false,
            'isSearching': false,
          }),
          FirebaseFirestore.instance
              .collection('player profiles')
              .doc(opponentId)
              .update({
            'status': 'in-game',
            'isAvailable': false,
            'isSearching': false,
          })
        ]);

        startGame(opponentId);
        return true;
      }

      // Wait for other player's response
      waitForMatchResponse(matchId, opponentId);
      return true;
    }

    // If no existing match, create a new match
    print('Creating new match with opponent: $opponentId');

    final matchRef = await FirebaseFirestore.instance
        .collection('matchingRoom')
        .add({
      'player1': widget.uid,
      'player2': opponentId,
      'status': 'pending',
      'player1Response': 'accept',
      'player2Response': null,
      'timestamp': FieldValue.serverTimestamp(),
    });

    final matchId = matchRef.id;
    print('Created new match: $matchId');

    // Update player statuses
    await Future.wait([
      FirebaseFirestore.instance
          .collection('player profiles')
          .doc(widget.uid)
          .update({
        'status': 'matched',
        'matchedWith': opponentId,
      }),
      FirebaseFirestore.instance
          .collection('player profiles')
          .doc(opponentId)
          .update({
        'status': 'matched',
        'matchedWith': widget.uid,
      })
    ]);

    // Show waiting dialog
    safeSetState(() => isLoading = false);
    waitForMatchResponse(matchId, opponentId);

    return true;
  } catch (e) {
    print('Error creating new match: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error starting match: $e'))
    );
    safeSetState(() => isLoading = false);
    return false;
  }
}


void showWaitingForResponseDialog(String matchId, String opponentId) {
  if (dialogShown) return;
  
  print('Showing waiting dialog for match: $matchId');
  
  // Cancel any existing match listener
  _waitingListener?.cancel();
  
  safeSetState(() {
    dialogShown = true;
  });
  
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      _activeDialogContext = dialogContext;
      
      // Set up listener for match updates
      _waitingListener = FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .snapshots()
        .listen(
          (snapshot) {
            if (!snapshot.exists) {
              print('Match document no longer exists');
              dismissActiveDialog();
              _noPlayersDialog();
              return;
            }
            
            final data = snapshot.data() as Map<String, dynamic>;
            print('Match data update: $data');
            
            final isPlayer1 = widget.uid == data['player1'];
            final otherResponseField = isPlayer1 ? 'player2Response' : 'player1Response';
            final myResponseField = isPlayer1 ? 'player1Response' : 'player2Response';
            
            // Make sure we've accepted
            if (data[myResponseField] != 'accept') {
              print('Our response is not accept, updating...');
              FirebaseFirestore.instance
                .collection('matchingRoom')
                .doc(matchId)
                .update({myResponseField: 'accept'});
              return;
            }
            
            // Check if both players accepted
            if (data['player1Response'] == 'accept' && data['player2Response'] == 'accept') {
              print('Both players accepted! Starting game...');
              
              // Update match status
              FirebaseFirestore.instance
                .collection('matchingRoom')
                .doc(matchId)
                .update({'status': 'confirmed'})
                .then((_) {
                  // Update both players' status
                  return Future.wait([
                    FirebaseFirestore.instance
                      .collection('player profiles')
                      .doc(widget.uid)
                      .update({
                        'status': 'in-game',
                        'isAvailable': false,
                        'isSearching': false,
                      }),
                    FirebaseFirestore.instance
                      .collection('player profiles')
                      .doc(opponentId)
                      .update({
                        'status': 'in-game',
                        'isAvailable': false,
                        'isSearching': false,
                      })
                  ]);
                })
                .then((_) {
                  // Close waiting dialog
                  dismissActiveDialog();
                  
                  // Start game with slight delay to ensure sync
                  Future.delayed(Duration(seconds: 5), () {
                    if (mounted) {
                      startGame(opponentId);
                    }
                  });
                })
                .catchError((error) {
                  print('Error starting game: $error');
                  dismissActiveDialog();
                  _noPlayersDialog();
                });
            }
            // Check if other player declined
            else if (data[otherResponseField] == 'decline') {
              print('Other player declined the match');
              
              _waitingListener?.cancel();
              _waitingListener = null;
              
              dismissActiveDialog();
              
              // Reset player statuses
              Future.wait([
                FirebaseFirestore.instance
                  .collection('player profiles')
                  .doc(widget.uid)
                  .update({
                    'status': 'online',
                    'isAvailable': true,
                    'isSearching': false,
                    'matchedWith': null,
                  }),
                FirebaseFirestore.instance
                  .collection('player profiles')
                  .doc(opponentId)
                  .update({
                    'status': 'online',
                    'isAvailable': true,
                    'isSearching': false,
                    'matchedWith': null,
                  })
              ]).then((_) {
                _noPlayersDialog();
              });
            }
            
          },
          onError: (error) {
            print('Error in match listener: $error');
            dismissActiveDialog();
            _noPlayersDialog();
          },
        );
        
      // Create the waiting dialog UI
      return WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          title: Text('Waiting for Response'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 20),
              Text('Waiting for the other player to respond...'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                // Cancel listener
                _waitingListener?.cancel();
                _waitingListener = null;
                
                // Close dialog
                dismissActiveDialog();
                
                // Decline match
                FirebaseFirestore.instance
                  .collection('matchingRoom')
                  .doc(matchId)
                  .get()
                  .then((doc) {
                    if (doc.exists) {
                      final data = doc.data() as Map<String, dynamic>;
                      final isPlayer1 = widget.uid == data['player1'];
                      final responseField = isPlayer1 ? 'player1Response' : 'player2Response';
                      
                      // Update response to decline
                      return FirebaseFirestore.instance
                        .collection('matchingRoom')
                        .doc(matchId)
                        .update({
                          responseField: 'decline',
                        });
                    }
                  })
                  .then((_) {
                    // Reset player statuses
                    return Future.wait([
                      FirebaseFirestore.instance
                        .collection('player profiles')
                        .doc(widget.uid)
                        .update({
                          'status': 'online',
                          'isAvailable': true,
                          'isSearching': false,
                          'matchedWith': null,
                        }),
                      FirebaseFirestore.instance
                        .collection('player profiles')
                        .doc(opponentId)
                        .update({
                          'status': 'online',
                          'isAvailable': true,
                          'isSearching': false,
                          'matchedWith': null,
                        })
                    ]);
                  })
                  .then((_) {
                    _noPlayersDialog();
                  })
                  .catchError((e) {
                    print('Error cancelling wait: $e');
                    _noPlayersDialog();
                  });
              },
              child: Text('Cancel'),
            ),
          ],
        ),
      );
    },
  ).then((_) {
    _activeDialogContext = null;
    
    // Clean up listener when dialog is closed
    _waitingListener?.cancel();
    _waitingListener = null;
    
    if (mounted) {
      safeSetState(() {
        dialogShown = false;
      });
    }
  });
}

  void showNextPlayer() {
  if (availablePlayers.isEmpty) {
    // If no players are available, show no players dialog
    _noPlayersDialog();
    return;
  }

  // Increment current index, wrapping around if needed
  currentIndex = (currentIndex + 1) % availablePlayers.length;

  // Show matching dialog for the next player
  _matchingScreenDialog(
    this, 
    context, 
    availablePlayers[currentIndex], 
    null, 
    availablePlayers[currentIndex]['uid'], 
    widget.uid
  );
}



Future<bool> acceptingMatch(String matchId, String opponentId) async {
  logState('acceptingMatch', 'Starting... matchId: $matchId, opponentId: $opponentId');
  
  safeSetState(() {
    isLoading = true;
    dialogShown = false; // Reset dialogShown to avoid conflicts
  });
  
  try {
    // First check if match exists
    final matchSnapshot = await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .get();
        
    if (!matchSnapshot.exists) {
      logState('acceptingMatch', 'Error: Match does not exist');
      safeSetState(() => isLoading = false);
      _noPlayersDialog();
      return false;
    }
    
    final matchData = matchSnapshot.data() as Map<String, dynamic>;
    logState('acceptingMatch', 'Match data: $matchData');
    
    // Check if already declined
    if (matchData['player1Response'] == 'decline' || matchData['player2Response'] == 'decline') {
      logState('acceptingMatch', 'Match already declined by someone');
      safeSetState(() => isLoading = false);
      _noPlayersDialog();
      return false;
    }
    
    // Determine which player we are
    final isPlayer1 = widget.uid == matchData['player1'];
    final responseField = isPlayer1 ? 'player1Response' : 'player2Response';
    final otherResponseField = isPlayer1 ? 'player2Response' : 'player1Response';
    
    logState('acceptingMatch', 'We are ${isPlayer1 ? "player1" : "player2"}, updating $responseField to accept');
    
    // Update our response to accept
    await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .update({
          responseField: 'accept',
        });
    
    // Get the updated match data
    final updatedMatchSnapshot = await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .get();
        
    if (!updatedMatchSnapshot.exists) {
      logState('acceptingMatch', 'Error: Match disappeared after updating our response');
      safeSetState(() => isLoading = false);
      _noPlayersDialog();
      return false;
    }
    
    final updatedMatchData = updatedMatchSnapshot.data() as Map<String, dynamic>;
    logState('acceptingMatch', 'Updated match data: $updatedMatchData');
    
    // Check other player's response
    final otherPlayerResponded = updatedMatchData[otherResponseField] != null;
    final otherPlayerAccepted = updatedMatchData[otherResponseField] == 'accept';
    
    logState('acceptingMatch', 'Other player responded: $otherPlayerResponded, accepted: $otherPlayerAccepted');
    
    // If both accepted, start game
    if (otherPlayerAccepted) {
      logState('acceptingMatch', 'Both players accepted, starting game');
      
      await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .update({
          'status': 'confirmed',
        });
      
      // Update player statuses
      await FirebaseFirestore.instance
          .collection('player profiles')
          .doc(widget.uid)
          .update({
        'status': 'in-game',
        'isAvailable': false,
      });
      
      await FirebaseFirestore.instance
          .collection('player profiles')
          .doc(opponentId)
          .update({
        'status': 'in-game',
        'isAvailable': false,
      });
      
      safeSetState(() => isLoading = false);
      startGame(opponentId);
      return true;
    } 
    // If other player declined, show no players
    else if (updatedMatchData[otherResponseField] == 'decline') {
      logState('acceptingMatch', 'Other player declined');
      safeSetState(() => isLoading = false);
      _noPlayersDialog();
      return false;
    } 
    // If waiting for other player, ensure match is still valid
    else if (updatedMatchData['status'] == 'pending') {
      logState('acceptingMatch', 'Waiting for other player to respond');
      
      
      safeSetState(() {
        isLoading = false;
        dialogShown = true; // Mark that we're showing a dialog
      });
      
     
      if (mounted) {
        waitForMatchResponse(matchId, opponentId);
      }
      return true;
    } else {
      logState('acceptingMatch', 'Unexpected match state: ${updatedMatchData['status']}');
      safeSetState(() => isLoading = false);
      _noPlayersDialog();
      return false;
    }
  } catch (e) {
    logState('acceptingMatch', 'Error: $e');
    safeSetState(() => isLoading = false);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Error accepting match: $e')));
    return false;
  }
}


void waitForMatchResponse(String matchId, String opponentId) {
  print('DEBUG: Entering waitForMatchResponse');
  print('DEBUG: Match ID: $matchId');
  print('DEBUG: Opponent ID: $opponentId');
  
  // Cancel any existing listener
  _waitingListener?.cancel();
  
  // Show waiting dialog
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) {
      // Set up listener for match updates
      _waitingListener = FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .snapshots()
        .listen(
          (snapshot) async {
            if (!snapshot.exists) {
              print('DEBUG: Match document no longer exists');
              if (Navigator.of(dialogContext).canPop()) {
                Navigator.of(dialogContext).pop();
              }
              _noPlayersDialog();
              return;
            }

            final data = snapshot.data() as Map<String, dynamic>;
            print('DEBUG: Snapshot data: $data');
            
            // Determine player identities
            final isPlayer1 = widget.uid == data['player1'];
            final otherResponseField = isPlayer1 ? 'player2Response' : 'player1Response';
            //final myResponseField = isPlayer1 ? 'player1Response' : 'player2Response';
            
            final otherExplicitlyDeclined = data[otherResponseField] == 'decline';
            final bothAccepted = data['player1Response'] == 'accept' && data['player2Response'] == 'accept';
            
            print('DEBUG: Other explicitly declined: $otherExplicitlyDeclined');
            print('DEBUG: Both accepted: $bothAccepted');
            
            
            if (otherExplicitlyDeclined) {
              print('DEBUG: Other player declined the match');
              
              _waitingListener?.cancel();
              _waitingListener = null;
              
              // Reset player statuses
              await Future.wait([
                FirebaseFirestore.instance
                  .collection('player profiles')
                  .doc(widget.uid)
                  .update({
                    'status': 'online',
                    'isAvailable': true,
                    'isSearching': false,
                    'matchedWith': null,
                  }),
                FirebaseFirestore.instance
                  .collection('player profiles')
                  .doc(opponentId)
                  .update({
                    'status': 'online',
                    'isAvailable': true,
                    'isSearching': false,
                    'matchedWith': null,
                  })
              ]);
              
              // Close waiting dialog
              if (Navigator.of(dialogContext).canPop()) {
                Navigator.of(dialogContext).pop();
              }
              
              // Show decline message
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => AlertDialog(
                  title: Text('Match Declined'),
                  content: Text('The other player declined the match.'),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        _noPlayersDialog();
                      },
                      child: Text('Search Again'),
                    ),
                  ],
                ),
              );
            }
            
            else if (bothAccepted) {
              print('DEBUG: Both players accepted - starting game');
              
              _waitingListener?.cancel();
              _waitingListener = null;
              
              // Update match status
              await FirebaseFirestore.instance
                .collection('matchingRoom')
                .doc(matchId)
                .update({'status': 'confirmed'});
                
              // Update player statuses
              await Future.wait([
                FirebaseFirestore.instance
                  .collection('player profiles')
                  .doc(widget.uid)
                  .update({
                    'status': 'in-game',
                    'isAvailable': false,
                    'isSearching': false,
                  }),
                FirebaseFirestore.instance
                  .collection('player profiles')
                  .doc(opponentId)
                  .update({
                    'status': 'in-game',
                    'isAvailable': false,
                    'isSearching': false,
                  })
              ]);
              
              // Close waiting dialog
              if (Navigator.of(dialogContext).canPop()) {
                Navigator.of(dialogContext).pop();
              }
              
              // Start game
              startGame(opponentId);
            }
            
          },
          onError: (error) {
            print('DEBUG: Error in match listener: $error');
            if (Navigator.of(dialogContext).canPop()) {
              Navigator.of(dialogContext).pop();
            }
            _noPlayersDialog();
          },
        );

      return AlertDialog(
        title: Text('Waiting for Response'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('Waiting for the other player to respond...'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              print('DEBUG: Cancel button pressed in waiting dialog');
              // Cancel waiting and update your response to decline
              _waitingListener?.cancel();
              _waitingListener = null;
              
              
              FirebaseFirestore.instance
                .collection('matchingRoom')
                .doc(matchId)
                .get()
                .then((doc) {
                  if (doc.exists) {
                    final data = doc.data() as Map<String, dynamic>;
                    final isPlayer1 = widget.uid == data['player1'];
                    final responseField = isPlayer1 ? 'player1Response' : 'player2Response';
                    
                    return FirebaseFirestore.instance
                      .collection('matchingRoom')
                      .doc(matchId)
                      .update({
                        responseField: 'decline',
                      });
                  }
                })
                .then((_) {
                  Navigator.of(dialogContext).pop();
                  _noPlayersDialog();
                })
                .catchError((e) {
                  print('Error cancelling wait: $e');
                  Navigator.of(dialogContext).pop();
                  _noPlayersDialog();
                });
            },
            child: Text('Cancel'),
          ),
        ],
      );
    },
  );
}


// Process Accept Response
Future<void> handleAcceptMatch(String? matchId, String opponentId) async {
  try {
    // Show loading dialog
    safeSetState(() => isLoading = true);
    
    // Clean up any stale matches
    await cleanupStaleMatches();
    
    
    if (matchId != null) {
      print('Accepting existing match: $matchId');
      
      // Get current match data
      final matchDoc = await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .get();
        
      if (!matchDoc.exists) {
        print('Match no longer exists');
        safeSetState(() => isLoading = false);
        _noPlayersDialog();
        return;
      }
      
      final matchData = matchDoc.data() as Map<String, dynamic>;
      final isPlayer1 = widget.uid == matchData['player1'];
      final responseField = isPlayer1 ? 'player1Response' : 'player2Response';
      final otherResponseField = isPlayer1 ? 'player2Response' : 'player1Response';
      
      // Check if other player has already declined
      if (matchData[otherResponseField] == 'decline') {
        print('Other player already declined');
        safeSetState(() => isLoading = false);
        _noPlayersDialog();
        return;
      }
      
      // Update our response to accept
      await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .update({
          responseField: 'accept',
        });
        
      // Get updated match data
      final updatedMatchDoc = await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .get();
        
      if (!updatedMatchDoc.exists) {
        print('Match disappeared after updating');
        safeSetState(() => isLoading = false);
        _noPlayersDialog();
        return;
      }
      
      final updatedMatchData = updatedMatchDoc.data() as Map<String, dynamic>;
      
      // Check if both players have now accepted
      if (updatedMatchData['player1Response'] == 'accept' && 
          updatedMatchData['player2Response'] == 'accept') {
        print('Both players accepted! Starting game...');
        
        // Update match status
        await FirebaseFirestore.instance
          .collection('matchingRoom')
          .doc(matchId)
          .update({'status': 'confirmed'});
          
        // Update both players' status
        await Future.wait([
          FirebaseFirestore.instance
            .collection('player profiles')
            .doc(widget.uid)
            .update({
              'status': 'in-game',
              'isAvailable': false,
              'isSearching': false,
            }),
          FirebaseFirestore.instance
            .collection('player profiles')
            .doc(opponentId)
            .update({
              'status': 'in-game',
              'isAvailable': false,
              'isSearching': false,
            })
        ]);
        
        // Close loading dialog and start game
        safeSetState(() => isLoading = false);
        startGame(opponentId);
      } else {
        // Waiting for other player to accept
        safeSetState(() => isLoading = false);
        showWaitingForResponseDialog(matchId, opponentId);
      }
    }
    
    else {
      print('Creating new match with player: $opponentId');
      
      // Create a new match
      final matchRef = await FirebaseFirestore.instance
        .collection('matchingRoom')
        .add({
          'player1': widget.uid,
          'player2': opponentId,
          'status': 'pending',
          'player1Response': 'accept',
          'player2Response': null,
          'timestamp': FieldValue.serverTimestamp(),
        });
        
      final newMatchId = matchRef.id;
      print('Created new match with ID: $newMatchId');
      
      // Update player statuses
      await Future.wait([
        FirebaseFirestore.instance
          .collection('player profiles')
          .doc(widget.uid)
          .update({
            'status': 'matched',
            'matchedWith': opponentId,
          }),
        FirebaseFirestore.instance
          .collection('player profiles')
          .doc(opponentId)
          .update({
            'status': 'matched',
            'matchedWith': widget.uid,
          })
      ]);
      
      
      safeSetState(() => isLoading = false);
      showWaitingForResponseDialog(newMatchId, opponentId);
    }
  } catch (e) {
    print('Error handling match acceptance: $e');
    safeSetState(() => isLoading = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error accepting match: $e')),
    );
    _noPlayersDialog();
  }
}


Future<void> handleExistingMatchAccept(String matchId, String opponentId) async {
  try {
    print('Accepting existing match: $matchId');
    
    // Get current match data
    final matchDoc = await FirebaseFirestore.instance
      .collection('matchingRoom')
      .doc(matchId)
      .get();
      
    if (!matchDoc.exists) {
      print('Match no longer exists');
      dismissActiveDialog();
      _noPlayersDialog();
      return;
    }
    
    final matchData = matchDoc.data() as Map<String, dynamic>;
    final isPlayer1 = widget.uid == matchData['player1'];
    final responseField = isPlayer1 ? 'player1Response' : 'player2Response';
    
    // Update our response to accept
    await FirebaseFirestore.instance
      .collection('matchingRoom')
      .doc(matchId)
      .update({
        responseField: 'accept',
      });
    
    
    final bothAccepted = await verifyBothPlayersAccepted(matchId);
    
    if (bothAccepted) {
      // Update match status
      await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .update({'status': 'confirmed'});
        
      // Update both players' status
      await Future.wait([
        FirebaseFirestore.instance
          .collection('player profiles')
          .doc(widget.uid)
          .update({
            'status': 'in-game',
            'isAvailable': false,
            'isSearching': false,
          }),
        FirebaseFirestore.instance
          .collection('player profiles')
          .doc(opponentId)
          .update({
            'status': 'in-game',
            'isAvailable': false,
            'isSearching': false,
          })
      ]);
      
      dismissActiveDialog();
      startGame(opponentId);
    } else {
      // Not both accepted yet, show waiting dialog
      dismissActiveDialog();
      showWaitingForResponseDialog(matchId, opponentId);
    }
  } catch (e) {
    print('Error handling match acceptance: $e');
    dismissActiveDialog();
    _noPlayersDialog();
  }
}

void dismissLoadingDialog() {
  if (Navigator.canPop(context)) {
    Navigator.pop(context);
  }
}


Future<void> createNewMatch(String opponentId) async {
  try {
    print('Creating new match with player: $opponentId');
    
    // Create a new match in Firestore
    final matchRef = await FirebaseFirestore.instance
      .collection('matchingRoom')
      .add({
        'player1': widget.uid,
        'player2': opponentId,
        'status': 'pending',
        'player1Response': 'accept',
        'player2Response': null,
        'timestamp': FieldValue.serverTimestamp(),
      });
      
    final newMatchId = matchRef.id;
    print('Created new match with ID: $newMatchId');
    
    // Update player statuses to show they're matched
    await Future.wait([
      FirebaseFirestore.instance
        .collection('player profiles')
        .doc(widget.uid)
        .update({
          'status': 'matched',
          'matchedWith': opponentId,
        }),
      FirebaseFirestore.instance
        .collection('player profiles')
        .doc(opponentId)
        .update({
          'status': 'matched',
          'matchedWith': widget.uid,
        })
    ]);
    
    // Always show waiting dialog for new matches
    dismissLoadingDialog();
    showEnhancedWaitingDialog(newMatchId, opponentId);
  } catch (e) {
    print('Error creating match: $e');
    dismissLoadingDialog();
    _noPlayersDialog();
  }
}


// Process Decline Response
Future<bool> processDeclineResponse(String matchId, String opponentId) async {
  try {
    // Get the current match data
    final matchDoc = await FirebaseFirestore.instance
      .collection('matchingRoom')
      .doc(matchId)
      .get();
      
    if (!matchDoc.exists) {
      print('Match does not exist: $matchId');
      return false;
    }

    final matchData = matchDoc.data() as Map<String, dynamic>;
    
    // Determine which player we are
    final isPlayer1 = widget.uid == matchData['player1'];
    final responseField = isPlayer1 ? 'player1Response' : 'player2Response';
    
    // Update our response to decline
    await FirebaseFirestore.instance
      .collection('matchingRoom')
      .doc(matchId)
      .update({
        responseField: 'decline',
      });
      
    // Reset both players to online status
    await Future.wait([
      FirebaseFirestore.instance
        .collection('player profiles')
        .doc(widget.uid)
        .update({
          'status': 'online',
          'isAvailable': true,
          'isSearching': false,
          'matchedWith': null,
        }),
      FirebaseFirestore.instance
        .collection('player profiles')
        .doc(opponentId)
        .update({
          'status': 'online',
          'isAvailable': true,
          'isSearching': false,
          'matchedWith': null,
        })
    ]);

    if (availablePlayers.isEmpty) {
      print('No players left. Showing no players dialog');
      _noPlayersDialog();
    } else {
      print('Showing next player');
      showNextPlayer();
    }
    
    return true;
  } catch (e) {
    print('Error processing decline response: $e');
    return false;
  }
}


  //Declining a match
  Future<bool> decliningMatch(String matchId, String opponentId, String currentUid) async {
  safeSetState(() => isLoading = true);

  try {
    final matchSnapshot = await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .get();

    if (!matchSnapshot.exists) {
      print('Error: Match document does not exist');
      return false;
    }
    final matchData = matchSnapshot.data() as Map<String, dynamic>;

    final isPlayer1 = currentUid == matchData['player1'];
    final responseField = isPlayer1 ? 'player1Response' : 'player2Response';

    await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .update({
      responseField: 'decline',
    });

    await FirebaseFirestore.instance
        .collection('player profiles')
        .doc(currentUid)
        .update({
      'status': 'online',
      'isAvailable': true,
      'matchedWith': null,
    });

    await FirebaseFirestore.instance
        .collection('player profiles')
        .doc(opponentId)
        .update({
      'status': 'online',
      'isAvailable': true,
      'matchedWith': null,
    });

    print('Match declined and players reset to available.');

    safeSetState(() {
      availablePlayers.removeWhere((player) => player['uid'] == opponentId);
    });

    if (availablePlayers.isEmpty) {
      print('No players left. Showing no players dialog');
      _noPlayersDialog(); // Show dialog for no players available
    } else {
      print('Showing next player');
      showNextPlayer();
    }
    return true;
  } catch (e) {
    print('Error declining match: $e');
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Error declining match: $e')));
    getPlayers();
    return false;
  } finally {
    safeSetState(() {
      isLoading = false;
      dialogShown = false;
    });
  }
}



void startGame(String opponentId) async {
  print('Starting game with opponent: $opponentId');
  
  if (!bothPlayersConfirmed) {
    print('ERROR: Attempted to start game without both players confirming');
    
    try {
     
      final p1Matches = await FirebaseFirestore.instance
        .collection('matchingRoom')
        .where('player1', isEqualTo: widget.uid)
        .where('player2', isEqualTo: opponentId)
        .where('status', isEqualTo: 'confirmed')
        .where('player1Response', isEqualTo: 'accept')
        .where('player2Response', isEqualTo: 'accept')
        .limit(1)
        .get();
        
      final p2Matches = await FirebaseFirestore.instance
        .collection('matchingRoom')
        .where('player2', isEqualTo: widget.uid)
        .where('player1', isEqualTo: opponentId)
        .where('status', isEqualTo: 'confirmed')
        .where('player1Response', isEqualTo: 'accept')
        .where('player2Response', isEqualTo: 'accept')
        .limit(1)
        .get();
      
      if (p1Matches.docs.isEmpty && p2Matches.docs.isEmpty) {
        print('BLOCKING: No confirmed match found with both acceptances');
        if (mounted) {
         
          _noPlayersDialog();
        }
        return; 
      } else {
        // Found a confirmed match, set flag and proceed
        print('Found confirmed match, proceeding to game');
        bothPlayersConfirmed = true;
      }
    } catch (e) {
      print('Error verifying match confirmation: $e');
      if (mounted) {
        _noPlayersDialog();
      }
      return; 
    }
  }
  

  if (mounted) {

    if (!bothPlayersConfirmed) {
      print('CRITICAL SAFETY BLOCK: Attempt to bypass confirmation check');
      _noPlayersDialog();
      return;
    }
    
    print('Proceeding to game with confirmed match');
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => StartCountDown(opponentId: opponentId),
      ),
    );
  }
}



Future<bool> verifyBothPlayersAccepted(String matchId) async {
  try {
    // Get the latest match data
    final matchDoc = await FirebaseFirestore.instance
      .collection('matchingRoom')
      .doc(matchId)
      .get();
      
    if (!matchDoc.exists) {
      print('Match does not exist: $matchId');
      return false;
    }
    
    final data = matchDoc.data() as Map<String, dynamic>;
    
    // Check if BOTH players have explicitly accepted
    if (data['player1Response'] == 'accept' && data['player2Response'] == 'accept') {
      print('VERIFIED: Both players have accepted the match');
      return true;
    } else {
      final player1Response = data['player1Response'];
      final player2Response = data['player2Response'];
      print('Match not ready: player1Response=$player1Response, player2Response=$player2Response');
      return false;
    }
  } catch (e) {
    print('Error verifying player acceptance: $e');
    return false;
  }
}


// Cleanup stale matches
Future<void> cleanupStaleMatches() async {
  try {
    print('Cleaning up stale matches...');
    
    final matchesQuery = await FirebaseFirestore.instance
      .collection('matchingRoom')
      .where('status', isEqualTo: 'pending')
      .get();
      
    for (final doc in matchesQuery.docs) {
      final data = doc.data();
      final timestamp = data['timestamp'] as Timestamp?;

       if (timestamp != null) {
        final matchTime = timestamp.toDate();
        final fiveMinutesAgo = DateTime.now().subtract(Duration(minutes: 5));
        
        if (matchTime.isBefore(fiveMinutesAgo)) {
      
      // Check if this player is involved
      if (data['player1'] == widget.uid || data['player2'] == widget.uid) {
        print('Found stale match: ${doc.id}');
        
        // Completely reset the match state
        await FirebaseFirestore.instance
          .collection('matchingRoom')
          .doc(doc.id)
          .update({
            'status': 'abandoned',
            'player1Response': null,
            'player2Response': null,
          });
      }
        }
      }
    }

    print('Stale matches cleanup complete');
  } catch (e) {
    print('Error cleaning up stale matches: $e');
  

 if (e.toString().contains('failed-precondition')) {
      try {
        final basicQuery = await FirebaseFirestore.instance
          .collection('matchingRoom')
          .where('status', isEqualTo: 'pending')
          .get();
        
        for (final doc in basicQuery.docs) {
          final data = doc.data();
          
          // Check if this player is involved
          if (data['player1'] == widget.uid || data['player2'] == widget.uid) {
            print('Found stale match (basic cleanup): ${doc.id}');
            
            await FirebaseFirestore.instance
              .collection('matchingRoom')
              .doc(doc.id)
              .update({
                'status': 'abandoned',
                'player1Response': null,
                'player2Response': null,
              });
          }
        }
      } catch (fallbackError) {
        print('Fallback cleanup error: $fallbackError');
      }
    }
  }
}



  Future<void> refreshAvailablePlayers() async {
    if (isFetchingPlayers) return;

  try {
    final players = await playerLogic.getAvailablePlayers(widget.uid);
    
    if (mounted) {
      setState(() {
        availablePlayers = players;
      });
    }
  } catch (e) {
    print('Error refreshing available players: $e');
  }
}

Future<bool> resetMatchState(String matchId) async {
  try {
    print('Attempting to reset match state');
    await FirebaseFirestore.instance
        .collection('matchingRoom')
        .doc(matchId)
        .update({
      'player1Response': null,
      'player2Response': null,
      'status': 'pending'
    });
    print('Match state reset successfully');
    return true;
  } catch (e) {
    print('Error resetting match state: $e');
    return false;
  }
}



 //Listener for match updates
  Stream<QuerySnapshot> listenForMatch(String playerId) {
    print('Setting up match listener for player: $playerId');
    //final timestamp = DateTime.now().millisecondsSinceEpoch - (60 * 1000); 

    return FirebaseFirestore.instance
        .collection('matchingRoom')
        .where('player1', isEqualTo: playerId)
        .where('status', isEqualTo: 'pending')
        .orderBy('timestamp', descending: true)
        .limit(1)
        .snapshots();     
  }

  Stream<QuerySnapshot> listenForAvailablePlayers() {
  return FirebaseFirestore.instance
      .collection('player profiles')
      .where('status', isEqualTo: 'online')
      .where('isAvailable', isEqualTo: true)
      .where('isSearching', isEqualTo: true)
      .snapshots();
}




  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
        body: Stack(
          children: [
           Align(
              alignment: Alignment(1.0, -0.8),
              child: SizedBox(
                width: 1.sw + 100,
                height: 700.h,
                child: Image.asset(
                  'assets/images/large_back_boulder.png',
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 20),
                  Text('Finding players...', 
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontFamily: 'KyivTypeTitling',
                    ),
                  ),
                ],
              ),
            ),
          ]
        )
      );
    }
    if (availablePlayers.isEmpty) {
      return Scaffold(
        backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
        body: Stack(
          children: [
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
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'No available players at the moment',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontFamily: 'KyivTypeTitling',
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => getPlayers(),
                    child: Text('Refresh'),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Screen5(uid: widget.uid),
                        ),
                      );
                    },
                    child: Text('Back to Home'),
                  ),
                ],
              ),
            ),
          ]
        )
      );
    }

  return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [
          // Rock dollar currency widget
          RockDollarsTotal(rockDollarTotal: rockDollarTotal),

          // Background elements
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
          Center(
            child: Text(
              'Finding a match...',
              style: TextStyle(
                color: Colors.white, 
                fontSize: 24,
                fontFamily: 'KyivTypeTitling',
              ),
            ),
          ),
          // Home button
          Align(
            alignment: Alignment.bottomRight,
            child: GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Screen5(uid: widget.uid),
                  ),
                );
              },
              child: Container(
                margin: EdgeInsets.all(20),
                child: Text(
                  "Back to Home",
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        offset: Offset(2.0, 2.0),
                        blurRadius: 3.0,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      )
    );
  }


    
   
    

void _matchingScreenDialog(
  PlayerMatchingState widgetState,
  BuildContext context,
  Map<String, dynamic> opponent,
  String? matchId,
  String opponentId,
  String userUid
) {
  if (!context.mounted) return;
  
  print('Showing match dialog for opponent: ${opponent['username']}');
  print('Match ID: $matchId');
  
  final opponentUsername = opponent['username'] ?? 'Unknown';
  final opponentProfilePicture = opponent['profilePictureUrl'] ?? '';
  final forfeit1 = opponent['forfeit1'] ?? 'No forfeit';
  final forfeit2 = opponent['forfeit2'] ?? 'No forfeit';
  final forfeit3 = opponent['forfeit3'] ?? 'No forfeit';
  
  widgetState.safeSetState(() {
    widgetState.dialogShown = true;
  });
  
  showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.transparent,
    builder: (dialogContext) {
      widgetState._activeDialogContext = dialogContext;
      return WillPopScope(
          onWillPop: () async => false,
          child: Material(
            type: MaterialType.transparency,
            child: Container(
               height: MediaQuery.of(context).size.height,
               width: MediaQuery.of(context).size.width,
               color: Color.fromRGBO(13, 169, 253, 1.0),
            child: Stack(
              fit: StackFit.expand,
              clipBehavior: Clip.hardEdge,
              children: [
                
              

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
                alignment: Alignment.topCenter,
                child: Container(
                  width: 430.w,
                  height: 95.h,
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(top: 20, left: 15, right: 15, bottom: 0),
                  decoration: BoxDecoration(
                      color: const Color(0xFFD9D9D9),
                      borderRadius: BorderRadius.circular(12)),
                  child: Text(
                    'Match',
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

                 Container(
                        alignment: Alignment(0.0, -0.65),
                        margin: EdgeInsets.only(top: 110),
                         child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(height: MediaQuery.of(context).size.height * 0.00),
                                Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                
                                    width: 120.w,
                                    height: 120.h,
                                    alignment: Alignment.center,
                                    child: CircleAvatar(
                                      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
                                      radius: 50,
                                     backgroundImage: opponentProfilePicture.isNotEmpty 
                                      ? NetworkImage(opponentProfilePicture)
                                       : AssetImage('assets/images/boulder_link_sc1.png') as ImageProvider,
                                    )),

                            Container(
                              width: 1.w,
                            ),

                            Align(
                                  child: Container(
                                    width: 200.w,
                                    height: 61.h,
                                    margin: EdgeInsets.all(15),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        color: const Color(0xFFD9D9D9),
                                        borderRadius: BorderRadius.circular(10)),
                                    child: Text(
                                      opponentUsername,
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
                            

                     SizedBox(height: 10), 



                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Align(
                              alignment: Alignment(0.0, 0.3),
                              child: Container(
                                  width: 90.w,
                                  height: 37.h,
                                  margin: EdgeInsets.all(5),
                                  padding: EdgeInsets.zero,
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
                            ),

                              
                              Container(
                                    width: 200.w,
                                    height: 61.h,
                                    margin: EdgeInsets.all(5),
                                    padding: EdgeInsets.zero,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        color: const Color(0xFFD9D9D9),
                                        borderRadius: BorderRadius.circular(10)),
                                    child: Text(
                                      '$forfeit1',
                                      style: TextStyle(
                                        fontFamily: 'KyivTypeTitling',
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),


                  Padding(
                    padding: EdgeInsets.only(
                      bottom: 10)), // Adds spacing between containers

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                            Container(
                                  width: 90.w,
                                  height: 37.h,
                                  margin: EdgeInsets.all(5),
                                  padding: EdgeInsets.zero,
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

                              
                              Container(
                                    width: 200.w,
                                    height: 61.h,
                                    margin: EdgeInsets.all(5),
                                    padding: EdgeInsets.zero,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        color: const Color(0xFFD9D9D9),
                                        borderRadius: BorderRadius.circular(10)),
                                    child: Text(
                                      '$forfeit2',
                                      style: TextStyle(
                                        fontFamily: 'KyivTypeTitling',
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                            ],
                          ),


                          Padding(
                              padding: EdgeInsets.only(
                              bottom: 10), // Adds spacing between containers
                                ),

                          
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Container(
                                      width: 90.w,
                                      height: 37.h,
                                      margin: EdgeInsets.all(5),
                                      padding: EdgeInsets.zero,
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

                                Container(
                                    width: 200.w,
                                    height: 61.h,
                                    margin: EdgeInsets.all(5),
                                    padding: EdgeInsets.zero,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        color: const Color(0xFFD9D9D9),
                                        borderRadius: BorderRadius.circular(10)),
                                    child: Text(
                                      '$forfeit3',
                                      style: TextStyle(
                                        fontFamily: 'KyivTypeTitling',
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                            
                                  ],
                                ),
                            ],
                           ),
                      ),
            
                 
       
          Align(
            alignment: Alignment(-1.25, 0.8),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/boulder_link_sc1.png',
                  width: 184.0.w,
                  height: 184.0.h
                ),
                Positioned(
                  top: 75.h,
                  left: 65.w,
            child: ElevatedButton(
              
              onPressed: () async {
                // First close the current dialog
                Navigator.pop(dialogContext);
                try {
                  // Show a loading dialog
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => AlertDialog(
                    title: Text("Processing..."),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 20),
                        Text("Processing your response..."),
                       ],
                      ),
                     ),
                    );
                     if (matchId != null) {
                     final success = await processDeclineResponse(matchId, opponentId);
                        if (Navigator.of(context).canPop()) {
                          Navigator.pop(context);
                        }
                      } else {

                        if (Navigator.of(context).canPop()) {
                          Navigator.pop(context);
                        }
                        // Show no players dialog
                        _noPlayersDialog();
                      }
                    } catch (e) {
                      print('Error during match decline: $e');
                      // Close any open dialogs
                      if (Navigator.of(context).canPop()) {
                        Navigator.pop(context);
                      }
                      
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error declining match: $e'))
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                   backgroundColor: Colors.transparent,
                   shadowColor: Colors.transparent,
                   padding: EdgeInsets.zero),

              child: Text(
                "Decline",
                style: TextStyle(
                  fontFamily: 'KyivTypeTitling',
                  color: const Color.fromARGB(255, 255, 255, 255),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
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
<<<<<<< lib/screen5.dart

          // Log out button
          Positioned(
            top: 25.h,
            left: 300.w,
            child: TextButton.icon(
              icon: Icon(
                Icons.person,
                size: 24.sp, // Adjusted for ScreenUtil
              ),
              onPressed: () async {
                print('logout button pressed');
                await AuthService().signOut();
                if (context.mounted) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LandScreen()),
                  );
                }
              },
              label: Text(
                'logout',
                style: TextStyle(fontSize: 16.sp), // Adjusted for ScreenUtil
              ),
            ),
          ),

          // Forfeit text containers
          Align(
            alignment: Alignment(-1.0, 0.4),
            child: SizedBox(
              height: 400.h,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Container(
                      width: 80.w,
                      height: 37.h,
                      margin: EdgeInsets.all(30.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(
                            10.r), // Adjusted for ScreenUtil
                      ),
                      child: Text(
                        'Forfeit 1',
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          fontSize: 16.sp, // Adjusted for ScreenUtil
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    child: Container(
                      width: 80.w,
                      height: 37.h,
                      margin: EdgeInsets.all(30.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(
                            10.r), // Adjusted for ScreenUtil
                      ),
                      child: Text(
                        'Forfeit 2',
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          fontSize: 16.sp, // Adjusted for ScreenUtil
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    child: Container(
                      width: 80.w,
                      height: 37.h,
                      margin: EdgeInsets.all(30.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(
                            10.r), // Adjusted for ScreenUtil
                      ),
                      child: Text(
                        'Forfeit 3',
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          fontSize: 16.sp, // Adjusted for ScreenUtil
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Editable forfeit containers
          Align(
            alignment: Alignment(0.9, 0.0),
            child: SizedBox(
              height: 400.h,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Container(
                      width: 172.w,
                      height: 61.h,
                      margin: EdgeInsets.all(20.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(
                            10.r), // Adjusted for ScreenUtil
                      ),
                      child: Text(
                        'Profile',
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          fontSize: 16.sp, // Adjusted for ScreenUtil
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    child: Container(
                      width: 172.w,
                      height: 61.h,
                      margin: EdgeInsets.all(20.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(
                            10.r), // Adjusted for ScreenUtil
                      ),
                      child: Text(
                        'Forfeit 1',
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          fontSize: 16.sp, // Adjusted for ScreenUtil
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    child: Container(
                      width: 172.w,
                      height: 61.h,
                      margin: EdgeInsets.all(20.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(
                            10.r), // Adjusted for ScreenUtil
                      ),
                      child: Text(
                        'Forfeit 2',
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          fontSize: 16.sp, // Adjusted for ScreenUtil
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    child: Container(
                      width: 172.w,
                      height: 61.h,
                      margin: EdgeInsets.all(20.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(
                            10.r), // Adjusted for ScreenUtil
                      ),
                      child: Text(
                        'Forfeit 3',
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          fontSize: 16.sp, // Adjusted for ScreenUtil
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
                  width: 184.0.w,
                  height: 184.0.h,
                ),
                Positioned(
                  top: 75.h,
                  left: 75.w,
                  // link to take to spools, screen 7
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const Screen7()),
                      );
                    },
                    child: Text(
                      "Spools",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        // drop shadow effect
                        shadows: [
                          Shadow(
                            offset: Offset(2.0.w, 2.0.h),
                            blurRadius: 3.0.r,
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
                  width: 184.0.w,
                  height: 184.0.h,
                ),
                Positioned(
                  top: 75.h,
                  left: 75.w,
                  // link to game play, screen 6
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const GameCountDown()), // Ensure it navigates back to LandScreen
                      );
                    },
                    child: Text(
                      "Play",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        // drop shadow effect
                        shadows: [
                          Shadow(
                            offset: Offset(2.0.w, 2.0.h),
                            blurRadius: 3.0.r,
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
                  width: 125.w,
                  height: 78.h,
                ),
                Positioned(
                  top: 20.h,
                  left: 20.w,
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
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        // drop shadow effect
                        shadows: [
                          Shadow(
                            offset: Offset(2.0.w, 2.0.h),
                            blurRadius: 3.0.r,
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
=======
>>>>>>> lib/screen5.dart
        ],
      ),
    ),

    // Accept Button
Align(
  alignment: Alignment(1.0, 0.8),
  child: Stack(
    children: [
      Image.asset(
        'assets/images/boulder_link_sc1.png',
        width: 184.0.w,
        height: 184.0.h
      ),
      Positioned(
        top: 75.h,
        left: 65.w,
        child: ElevatedButton(
onPressed: () {
  // First close the dialog
  Navigator.pop(dialogContext);
  
  // Show a loading indicator
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext loadingContext) {
      return AlertDialog(
        title: Text('Processing...'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('Processing your response...'),
          ],
        ),
      );
    }
  );
    if (matchId != null) {
    // This is a response to an invitation
    handleExistingMatchAccept(matchId, opponentId);
  } else {
    // This is a new invitation
    createNewMatch(opponentId);
  }
},
style: ElevatedButton.styleFrom(
 backgroundColor: Colors.transparent,
  shadowColor: Colors.transparent,
padding: EdgeInsets.zero),
  child: Text(
            "Accept",
            style: TextStyle(
              fontFamily: 'KyivTypeTitling',
              color: const Color.fromARGB(255, 255, 255, 255),
              fontSize: 24,
              fontWeight: FontWeight.bold,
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
 
      

            Align(
                alignment: Alignment(-1.0, 1.07),
                child: Container(
                 margin: EdgeInsets.only(left: 20, bottom: 20),
                  child: Stack(
                   children: [
                    Image.asset(
                      'assets/images/homerock.png',
                      width: 125,
                      height: 78,
                    ),
                    Positioned.fill(
                      child: Center(
                      child: GestureDetector(
                        onTap: () {   
                          showDialog(
                            context: context,
                            builder: (BuildContext dialogContext) {
                              final List<String> forfeitReasons = [
                                'Extortion',
                                'Nudity',
                                'Dangerous',
                                'Illegal',
                              ];
      
                            // Map to track selected reasons
                            Map<String, bool> selectedReasons = {};
                            for (var reason in forfeitReasons) {
                              selectedReasons[reason] = false;
                            }
      
                            bool isSubmitting = false;
                            
                            return StatefulBuilder(
                              builder: (context, setState) {
                                return AlertDialog(
                                  title: const Text('Forfeit Report'),
                                  content: SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text('Please select the appropriate infringement'),
                                        const SizedBox(height: 10),
                                        ...forfeitReasons.map((reason) {
                                          return CheckboxListTile(
                                            title: Text(reason),
                                            value: selectedReasons[reason],
                                            onChanged: (bool? value) {
                                              setState(() {
                                                selectedReasons[reason] = value ?? false;
                                              });
                                            },
                                            contentPadding: EdgeInsets.zero,
                                            controlAffinity: ListTileControlAffinity.leading,
                                            dense: true,
                                          );
                                        }).toList(),
                                            ],
                                          ),
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.of(context).pop(),
                                            child: const Text('Back'),
                                          ),
                                          ElevatedButton(
                                            onPressed: isSubmitting ? null : () async {
                                              setState(() {
                                                isSubmitting = true;
                                              });
                                        // Get all selected reasons
                                        List<String> reasonsList = selectedReasons.entries
                                            .where((entry) => entry.value)
                                            .map((entry) => entry.key)
                                            .toList();
                                        // Don't submit if no reasons selected
                                        if (reasonsList.isEmpty) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(content: Text('Please select at least one reason')),
                                          );
                                          setState(() {
                                            isSubmitting = false;
                                          });
                                          return;
                                        }
                                        try {
                                          String reporterId = userUid;  // The user who is reporting
                                          String reportedId = opponentId;  // The user being reported
                                          
                                          // Create report document in Firestore
                                          await FirebaseFirestore.instance.collection('forfeit_reports').add({
                                            'reporterId': reporterId,
                                            'reportedId': reportedId,
                                            'reasons': reasonsList,                   
                                            'status': 'pending',
                                          });
                                          Navigator.of(context).pop();
                                          ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(content: Text('Forfeit report submitted')),
                                                );
                                            } catch (e) {
                                            // Show error message
                                            ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(content: Text('Error submitting report: $e')),
                                                );
                                                setState(() {
                                                    isSubmitting = false;
                                                  });
                                                }
                                              },
                                              child: isSubmitting
                                                  ? const SizedBox(
                                                      width: 20,
                                                      height: 20,
                                                      child: CircularProgressIndicator(strokeWidth: 2),
                                                    )
                                                  : const Text('Report'),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                );
                      
                      
                                  Text(
                                    'Report',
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
                                  );
                                }
                              ),
                            ),
                    ),
                           ],
                          ),
                          ),
                        ),


             //Home boulder
               Align(
                alignment: Alignment(1.0, 1.0),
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
                            MaterialPageRoute(
                                builder: (context) => Screen5(uid: userUid),
                              ), 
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
            
        
               ]
             )
          )
        )
      );
  }
  );
  }
}
