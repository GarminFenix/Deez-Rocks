import 'package:cloud_firestore/cloud_firestore.dart';


class DatabaseService{

  final String uid;
  DatabaseService({required this.uid});

  // collection reference
  final CollectionReference playerProfiles = FirebaseFirestore.instance.collection('player profiles');
  final CollectionReference matchingRoom = FirebaseFirestore.instance.collection('matchingroom');

  Future updateUserData(
    String username,
    String profilePicture,
    String forfeit1,
    String forfeit2,
    String forfeit3,
    int rockDollars,
    List<String> spoolsMade,
    List <String> spoolsToVerify,
    List <String> previousOpponents,
    bool isAvailable, 
    String status 
    )  async {
        return await playerProfiles.doc(uid).set({
          'username' : username,
          'profilePicture' : profilePicture,
          'forfeit1' : forfeit1,
          'forfeit2' : forfeit2,
          'forfeit3' : forfeit3,
          'rockDollars' : rockDollars,
          'spoolsMade' : spoolsMade,
          'spoolsToVerify' : spoolsToVerify,
          'previousOpponents' : previousOpponents,
          'status': status,
          'isAvailable': isAvailable,
          'lastActive': DateTime.now().toUtc().toIso8601String(),
        });
    }


    //Fetching all available players
    Future<List<Map<String, dynamic>>> getAvailablePlayers() async {
      QuerySnapshot snapshot = await playerProfiles
        .where('status', isEqualTo: 'online')  //Online players
        .where('isAvailable', isEqualTo: true) //Available players
        .get();

      return snapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();
    }

    //Updating players status
    Future updatingPlayerStatus(String status, bool isAvailable) async {
      return await playerProfiles.doc(uid).update({
        'status' : status,
        'isAvailable':  isAvailable,
        'lastActive': DateTime.now().toUtc().toIso8601String(),
      });
    }


    //Updating players as 'in-game' if already playing a game
    Future playerIsInGame(String opponentId) async {
      await playerProfiles.doc(uid).update({'status': 'in-game', 'isAvailable': false});
      await playerProfiles.doc(opponentId).update({'status': 'in-game', 'isAvailable': false});
    }

    //Creating a new match
    Future<void> newMatch(String opponentId) async {
      await matchingRoom.add({
        'player1': uid,
        'player2': opponentId,
        'status': 'pending',
        'player1Response': null,
        'player2Response': null,
        'timestamp': DateTime.now().toUtc().toIso8601String(),
      });

      await playerProfiles.doc(uid).update({'status': 'matched', 'matchedWith': opponentId});
      await playerProfiles.doc(opponentId).update({'status': 'matched', 'matchedWith': uid});
    }

    //Updates whether player accepts or declines
    Future<void> updateMatchResponse(String matchId, String response) async {
      final matchSnapshot = await matchingRoom.doc(matchId).get();
      final matchData = matchSnapshot.data() as Map<String, dynamic>;

      if (matchData['player1'] == uid) {
        await matchingRoom.doc(matchId).update({'player1Response': response});
      } else if (matchData['player2'] == uid) {
        await matchingRoom.doc(matchId).update({'player2Response': response});
      }
    }

  //Cancelling match and updating collection
    Future<void> cancelMatch(String matchId, String opponentId) async {
      await matchingRoom.doc(matchId).delete();
      await playerProfiles.doc(uid).update({'status': 'available', 'matchedWith': null});
      await playerProfiles.doc(opponentId).update({'status': 'available', 'matchedWith': null});
    }

    //Listener for match updates
    Stream<QuerySnapshot> listenForMatch(String playerId) {
      return matchingRoom
      .where('player1', isEqualTo: playerId)
      .where('status', isEqualTo: 'pending')
      .snapshots();
    }
}