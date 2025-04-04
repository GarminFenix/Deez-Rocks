import 'package:cloud_firestore/cloud_firestore.dart';


class DatabaseService{

  final String uid;
  DatabaseService({required this.uid});

  // collection reference
  final CollectionReference playerProfiles = FirebaseFirestore.instance.collection('player profiles');

  Future updateUserData(
    String username,
    String profilePicture,
    String forfeit1,
    String forfeit2,
    String forfeit3,
    String lastOpponent,
    int rockDollars,
    List<String> spoolsMade,
    List <String> spoolsToVerify,
    List <String> previousOpponents,
    List <String> comments,
    bool isAvailable,
    bool isSearching,
    String status,
    String matchedWith 
    )  async {
        return await playerProfiles.doc(uid).set({
          'username' : username,
          'profilePicture' : profilePicture,
          'forfeit1' : forfeit1,
          'forfeit2' : forfeit2,
          'forfeit3' : forfeit3,
          'lastOpponent' : lastOpponent,
          'rockDollars' : rockDollars,
          'spoolsMade' : spoolsMade,
          'spoolsToVerify' : spoolsToVerify,
          'previousOpponents' : previousOpponents,
          'comments' : comments,
          'status' : status,
          'isSearching' : isSearching,
          'isAvailable' : isAvailable,
          'matchedWith' : matchedWith,
          'lastActive' : DateTime.now().toUtc().toIso8601String(),

        });
    }

    // get player profile stream
    Stream<QuerySnapshot> get profiles {
      return playerProfiles.snapshots();
    }


}