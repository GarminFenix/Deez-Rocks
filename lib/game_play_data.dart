import 'package:cloud_firestore/cloud_firestore.dart';

class GamePlayDataService {
  final String gameId;
  GamePlayDataService({required this.gameId});

  final CollectionReference gamePlayData =
      FirebaseFirestore.instance.collection('game play data');

  // Method to create a game play data document with initialized fields
  Future<void> createGamePlayData(
    String player1Uid, 
    String player2Uid,
  ) async {
    try {
      // Check if document already exists
      DocumentSnapshot gameSnapshot = await gamePlayData.doc(gameId).get();
      if (!gameSnapshot.exists) {
        print('Creating new game play data for gameId: $gameId');
        await gamePlayData.doc(gameId).set({
          'player1Uid': player1Uid,
          'player2Uid': player2Uid,
          'player1DrawGame1': null,
          'player2DrawGame1': null,
          'player1DrawGame2': null,
          'player2DrawGame2': null,
          'player1DrawGame3': null,
          'player2DrawGame3': null,
          'winnerGame1' : null,
          'winnerGame2' : null,
          'winnerGame3' : null,
          'player1Score' : 0,
          'player2Score' : 0,
          'rounds': [],
          'timestamp': FieldValue.serverTimestamp(),
        });
      } else {
        print('Game play data already exists for gameId: $gameId');
      }
    } catch (e) {
      print('Error creating game play data: $e');
    }
  }

  // Method to update player choices
  Future<void> updatePlayerChoice(String playerField, String choice) async {
    try {
      print('Updating $playerField with choice: $choice');
      await gamePlayData.doc(gameId).update({
        playerField: choice,
      });
    } catch (e) {
      print('Error updating $playerField choice: $e');
    }
  }

  // Method to update game play data with results
  Future<void> updateGamePlayResults(
    List<Map<String, String>> rounds,
    String winnerUid,
    String loserUid,
  ) async {
    try {
      print('Updating game play results...');
      await gamePlayData.doc(gameId).update({
        'rounds': rounds,
        'winnerUid': winnerUid,
        'loserUid': loserUid,
        'timestamp': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print('Error updating game play results: $e');
    }
  }


  // Method to update the winnerUid and loserUid in Firestore
Future<void> updateGameResult(String winnerUid, String loserUid) async {
  try {
    print('Updating game result: winnerUid=$winnerUid, loserUid=$loserUid');
    await gamePlayData.doc(gameId).update({
      'winnerUid': winnerUid,
      'loserUid': loserUid,
      'timestamp': FieldValue.serverTimestamp(),
    });
  } catch (e) {
    print('Error updating game result: $e');
  }
}


  // Method to fetch game play data
  Future<DocumentSnapshot> getGamePlayData() async {
    try {
      return await gamePlayData.doc(gameId).get();
    } catch (e) {
      print('Error fetching game play data: $e');
      throw Exception('Error fetching game play data');
    }
  }

  // Method to update scores after each round
  Future<void> updatePlayerScores(int player1Score, int player2Score) async {
    try {
      print('Updating scores: player1Score=$player1Score, player2Score=$player2Score');
      await gamePlayData.doc(gameId).update({
        'player1Score': player1Score,
        'player2Score': player2Score,
      });
    } catch (e) {
      print('Error updating scores: $e');
    }
  }

  // Method to update rounds dynamically
  Future<void> updateRounds(List<Map<String, String>> rounds) async {
    try {
      print('Updating rounds...');
      await gamePlayData.doc(gameId).update({
        'rounds': rounds,
      });
    } catch (e) {
      print('Error updating rounds: $e');
    }
  }

  // method to update rockdollars
  Future<void> updatePlayerRockDollars(String playerUid, int rockDollars) async {
  try {
    print('Updating Rock Dollars for $playerUid: $rockDollars');
    await FirebaseFirestore.instance
        .collection('player profiles')
        .doc(playerUid)
        .update({'rockDollars': rockDollars});
  } catch (e) {
    print('Error updating Rock Dollars: $e');
  }
}


// method to delete document at end of game
Future<void> deleteGamePlayData() async {
  try {
    await gamePlayData.doc(gameId).delete();
    print("Game play data document deleted successfully for gameId: $gameId");
  } catch (e) {
    print("Error deleting game play data document: $e");
  }
}



  // Stream for listening to game play data changes
  Stream<DocumentSnapshot> get gameData {
    return gamePlayData.doc(gameId).snapshots();
  }
}
