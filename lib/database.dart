import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService {
  final String uid;
  DatabaseService({required this.uid});

  // collection reference
  final CollectionReference playerProfiles =
      FirebaseFirestore.instance.collection('player profiles');
  final CollectionReference matchingRoom =
      FirebaseFirestore.instance.collection('matchingroom');

  Future updateUserData(
      String username,
      String profilePicture,
      String forfeit1,
      String forfeit2,
      String forfeit3,
      int rockDollars,
      List<String> spoolsMade,
      List<String> spoolsToVerify,
      List<String> previousOpponents,
      bool isAvailable,
      String status) async {
    return await playerProfiles.doc(uid).set({
      'username': username,
      'profilePicture': profilePicture,
      'forfeit1': forfeit1,
      'forfeit2': forfeit2,
      'forfeit3': forfeit3,
      'rockDollars': rockDollars,
      'spoolsMade': spoolsMade,
      'spoolsToVerify': spoolsToVerify,
      'previousOpponents': previousOpponents,
      'status': status,
      'isAvailable': isAvailable,
      'lastActive': DateTime.now().toUtc().toIso8601String(),
    });
  }
}
