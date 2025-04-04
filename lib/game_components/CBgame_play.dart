/*// import 'package:flutter/material.dart';
// import 'package:deez_nuts_build_1/screen6.dart';
// import 'package:flutter/services.dart';

// import 'package:flutter_screenutil/flutter_screenuntil.dart';

// import 'package:firebase_storage/firebase_storage.dart';

// import 'package:http/http.dart' as http;
// import 'package:share_plus/share_plus.dart';
// import 'package:path_provider/path_provider.dart';

// import 'package:comment_box/comment/comment.dart';

// import 'package:provider/provider.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';



//TODO: set up the firebase game play database - needs work!!
//adding userid, opponentid, the game loop, rock v rock, rock v paper, rock v scissors etc, 
//update counters for scores and rock dollars, send and recieve user/opponent button selection and win/lose/draw responses



// class GamePlay extends StatefulWidget {
//   const GamePlay({super.key});

//   @override
//   _GamePlayState createState() => _GamePlayState();
// }

// class _GamePlayState extends State<GamePlay> {
//   GamePlayController? _controller;
//   bool isLoading = true;
//   //any other bools ?
//   ListResult? gameButtons;
//   List<Reference> gameReference = [];
//   String? nextGameButton;
//   int currentGameButtonIndex = 0;
//   final GlobalKey<FormState>  formKey = GlobalKey<FormState>();
//   final TextEditingDeltaReplacement resultController = TextEditingDeltaReplacement();

//   @override
//   void initState() {
//     super.initState();
//     _initializeGamePlay
//   }

// //load game board from firebase and initiate play
// Future<void>_initializeGamePlay() async {
//   try {
//     //get current user's UserId
//     final userID = FirebaseAuth.instance.currentUser?.uid;
//     if (userId == null) {
//       throw Exception('no user is logged in');
//     }

//     //get current user's profile
//     final userDoc = await FirebaseFirestore.instance
//     .colecction('player profiles')
//     .doc(userId)
//     .get();

//     //get last opponent's opponentId(userId)


//     //get game buttons from game button list
//     final gameButton = (userDoc.data() as Map<String, dynamic>)
//     //add code here

//     _controller == GamePlayController.networkUrl(Uri.parse()//add code inside ()
//     _controller?
//   }
// }

// } */