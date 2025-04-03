// import 'dart:async';

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/foundation.dart';
// import 'package:logging/logging.dart';

// import 'package:deez_nuts_build_1/game_state.dart';
// import  'package:deez_nuts_build_1/game_components/play_area.dart';
// import 'package:deez_nuts_build_1/src/game_buttons.dart';



// class FirestoreController {
//   static final _log = Logger('FirestoreController');

//   final FirebaseFirestore instance;
//   final BoardState boardState;

//   //to be ready for match-making, add a Firestore collection called matches.
//   late final _matchRef = instance.collection('matches').doc('match_1');

//   late final _areaOneRef = _matchRef
//   .collection('areas')
//   .doc('area_one')
//   .withConverter<List<gameButtons>>(fromFirestore: _gameButtonsFromFirestore, toFirestore: _gameButtonsToFirestore,
//   );

//   late final _areaTwoRef
// // }