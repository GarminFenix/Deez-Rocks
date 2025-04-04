import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'game_play_data.dart';
import 'screen5.dart';
import 'screen7.dart';
import 'screen6a.dart';
import 'package:provider/provider.dart';
import 'myuser.dart';
import 'screen6winner.dart';

class Screen6 extends StatefulWidget {
  final String opponentId; // take opponentId from screen5

  const Screen6({Key? key, required this.opponentId}) : super(key: key);

  @override
  _Screen6State createState() => _Screen6State();
}

class _Screen6State extends State<Screen6> {
  int playerScore = 0; // Track wins for player 1
  int opponentScore = 0; // Track wins for player 2
  int playerRockDollars = 0; // Rock dollars for player 1
  int opponentRockDollars = 0; // Rock dollars for player 2
  String playerAvatar = ""; // Avatar URL for player 1
  String opponentAvatar = ""; // Avatar URL for player 2
  String gameMessage = "Choose!"; // Initial game message
  String selectedChoice = ""; // Store player 1's choice

  late GamePlayDataService gamePlayDataService;
  late String gameId;

  int currentRound = 1; 

  List<Map<String, String>> roundResults = []; // Store results for each round

@override
void initState() {
  super.initState();

   // Initialize the game data service one game id
  gamePlayDataService = GamePlayDataService(gameId: "unique_game_id");

  // Ensure game play data document exists (create if needed)
  final MyUser? myUser = Provider.of<MyUser?>(context, listen: false);
  final String player1Uid = myUser?.uid ?? ''; // Logged-in player's UID
  final String player2Uid = widget.opponentId; // Opponent's UID

  gamePlayDataService.getGamePlayData().then((snapshot) {
    if (!snapshot.exists) {
      // Create the document if it doesn't exist
      print("Game play data does not exist. Creating new game document.");
      gamePlayDataService.createGamePlayData(player1Uid, player2Uid).then((_) {
        fetchPlayersData();
      }).catchError((error) {
        print("Error creating game play data: $error");
        setState(() {
          gameMessage = "Error initializing game!";
        });
      });
    } else {
      // Game document already exists, fetch player data
      print("Game play data found. Joining existing game.");
      fetchPlayersData();
    }
  }).catchError((error) {
    print("Error checking game play data: $error");
    setState(() {
      gameMessage = "Error initializing game data!";
    });
  });
}


Future<void> fetchPlayersData() async {
  try {
    final MyUser? myUser = Provider.of<MyUser?>(context, listen: false);
    final String player1Uid = myUser?.uid ?? '';
    if (player1Uid.isEmpty) {
      throw Exception('Error: Logged-in user UID is null or empty.');
    }

    final String player2Uid = widget.opponentId; // Opponent's UID

    // Fetch player profiles
    DocumentSnapshot player1Profile = await FirebaseFirestore.instance
        .collection('player profiles')
        .doc(player1Uid)
        .get();

    DocumentSnapshot player2Profile = await FirebaseFirestore.instance
        .collection('player profiles')
        .doc(player2Uid)
        .get();

    if (player1Profile.exists && player2Profile.exists) {
      if (mounted) {
        setState(() {
          playerAvatar = player1Profile['profilePicture'];
          playerRockDollars = player1Profile['rockDollars'];

          opponentAvatar = player2Profile['profilePicture'];
          opponentRockDollars = player2Profile['rockDollars'];
        });
      }
    } else {
      if (mounted) {
        setState(() {
          gameMessage = "Error: Player profiles not found!";
        });
      }
    }
  } catch (e) {
    if (mounted) {
      setState(() {
        gameMessage = "Error fetching player data!";
      });
    }
    print(e); // Log error for debugging
  }
}


Future<void> updateChoice(String choice) async {
  if (!mounted) return; // Prevent execution if the widget is disposed

  setState(() {
    selectedChoice = choice;
    gameMessage = "Waiting for the result...";
  });

  try {
    // Update the player's choice for the current round
    final MyUser? myUser = Provider.of<MyUser?>(context, listen: false);
    final String playerUid = myUser?.uid ?? '';

    // Determine the field for the player's choice
    DocumentSnapshot gameSnapshot = await gamePlayDataService.getGamePlayData();
    final data = gameSnapshot.data() as Map<String, dynamic>;
    String playerField = (data['player1Uid'] == playerUid)
        ? 'player1DrawGame$currentRound'
        : 'player2DrawGame$currentRound';

    await gamePlayDataService.updatePlayerChoice(playerField, choice);
    print("Updated $playerField with choice: $choice");

    // Set up a Firestore stream listener for the current game document
    gamePlayDataService.gameData.listen((DocumentSnapshot snapshot) {
      final updatedData = snapshot.data() as Map<String, dynamic>;

      String player1Choice = updatedData['player1DrawGame$currentRound'] ?? '';
      String player2Choice = updatedData['player2DrawGame$currentRound'] ?? '';
      String winner = updatedData['winnerGame$currentRound'] ?? '';

      // Trigger determineWinner when both choices are populated
      if (player1Choice.isNotEmpty && player2Choice.isNotEmpty && winner.isEmpty) {
        print("Both choices are made. Proceeding to determineWinner...");
        determineWinner(); // Call without await
      }

      // Update UI and check for game end when `winnerGameX` is populated
      if (winner.isNotEmpty) {
        print("Winner for round $currentRound is $winner");

        setState(() {
          if (winner == "Player 1") {
            playerScore++;
          } else if (winner == "Player 2") {
            opponentScore++;
          }

          gameMessage = "Choose!";
          selectedChoice = "";

          // Check if the game is over
          if (playerScore == 2 || opponentScore == 2) {
            final String winnerUid = playerScore == 2 ? updatedData['player1Uid'] : updatedData['player2Uid'];
            final String loserUid = playerScore == 2 ? updatedData['player2Uid'] : updatedData['player1Uid'];

            // Update the winnerUid and loserUid in Firestore
            gamePlayDataService.updateGameResult(winnerUid, loserUid); // Call without await

            // Update the lastOpponent field for both players
            updateLastOpponentFields(winnerUid, loserUid); // Call without await

            // Navigate based on the current player's role
            if (playerUid == winnerUid) {
              // Player is the winner
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Screen6Winner()),
              );
            } else if (playerUid == loserUid) {
              // Player is the loser
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Screen6a()),
              );
            }
          } else {
            // Proceed to the next round
            currentRound++;
          }
        });
      }
    });
  } catch (error) {
    if (mounted) {
      setState(() {
        gameMessage = "Error updating your choice!";
      });
    }
    print("Error in updateChoice: $error");
  }
}




Future<void> updateLastOpponentFields(String winnerUid, String loserUid) async {
  try {
    // Update the winner's lastOpponent field
    await FirebaseFirestore.instance
        .collection('player profiles')
        .doc(winnerUid)
        .update({'lastOpponent': loserUid});
    print("Updated lastOpponent for winner: $winnerUid");

    // Update the loser's lastOpponent field
    await FirebaseFirestore.instance
        .collection('player profiles')
        .doc(loserUid)
        .update({'lastOpponent': winnerUid});
    print("Updated lastOpponent for loser: $loserUid");
  } catch (error) {
    print("Error updating lastOpponent fields: $error");
  }
}









Future<void> determineWinner() async {
  try {
    final DocumentSnapshot gameSnapshot = await gamePlayDataService.getGamePlayData();
    final data = gameSnapshot.data() as Map<String, dynamic>;

    String player1Choice = data['player1DrawGame$currentRound'] ?? '';
    String player2Choice = data['player2DrawGame$currentRound'] ?? '';

    if (player1Choice.isEmpty || player2Choice.isEmpty) {
      print("Both choices are required to determine a winner.");
      return;
    }

    // Determine the winner
    String roundWinner;
    if (player1Choice == player2Choice) {
      roundWinner = "None"; // It's a draw
    } else if ((player1Choice == "Rock" && player2Choice == "Scissors") ||
               (player1Choice == "Paper" && player2Choice == "Rock") ||
               (player1Choice == "Scissors" && player2Choice == "Paper")) {
      roundWinner = "Player 1";
    } else {
      roundWinner = "Player 2";
    }

    // Update the winner for the round in Firestore
    await gamePlayDataService.updatePlayerChoice('winnerGame$currentRound', roundWinner);
    print("WinnerGame$currentRound updated to: $roundWinner");
  } catch (error) {
    print("Error in determineWinner: $error");
  }
}












  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [
          AppBar(
            backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
            actions: [
              CircleAvatar(
                backgroundImage: NetworkImage(playerAvatar),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Text(
                  "$playerScore - $opponentScore",
                  style: TextStyle(
                    fontFamily: 'KyivTypeTitling',
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              CircleAvatar(
                backgroundImage: NetworkImage(opponentAvatar),
              ),
            ],
          ),
          Positioned(
            top: 33.h,
            left: 20.w,
            child: Container(
              alignment: Alignment.center,
              width: 150.w,
              height: 45.h,
              decoration: BoxDecoration(
                color: Color(0xFFA0A9B2),
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/rock_dollar.png',
                    width: 30.w,
                    height: 30.h,
                  ),
                  Text(
                    '$playerRockDollars',
                    style: TextStyle(
                      fontFamily: 'KyivTypeTitling',
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          GameFrame(),

          Positioned.fill(
            child: Align(
              alignment: Alignment.center,
              child: Text(
                gameMessage,
                style: TextStyle(
                  fontFamily: 'KyivTypeTitling',
                  fontSize: 36.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 100.h,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () => updateChoice("Rock"),
                  child: Image.asset(
                    'assets/images/game_rock.png',
                    width: 80.w,
                    height: 80.h,
                  ),
                ),
                GestureDetector(
                  onTap: () => updateChoice("Paper"),
                  child: Image.asset(
                    'assets/images/game_paper.png',
                    width: 80.w,
                    height: 80.h,
                  ),
                ),
                GestureDetector(
                  onTap: () => updateChoice("Scissors"),
                  child: Image.asset(
                    'assets/images/game_scissors.png',
                    width: 80.w,
                    height: 80.h,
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


class GameFrame extends StatelessWidget {
  const GameFrame({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/rockframe_1.png"),
        ),
      ),
      child: null,
    );
  }
}