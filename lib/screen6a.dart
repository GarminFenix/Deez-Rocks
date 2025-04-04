import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'screen5.dart';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; 
import 'database.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:math';
import 'myuser.dart';



            // THIS IS THE UPLOAD SCREEN
class Screen6a extends StatefulWidget {
  const Screen6a({super.key});
  

  @override
  _Screen6aState createState() => _Screen6aState();
}

class _Screen6aState extends State<Screen6a> {
  PlatformFile? pickedFile;
  UploadTask? uploadTask;
  bool isUploading = false;

  String forfeitText = "Loading forfeit...";
  bool isLoading = true;

@override
  void initState() {
    super.initState();
    fetchOpponentForfeit();
  }

  Future<void> fetchOpponentForfeit() async {
    try {
      // Fetch the current user's profile
      final MyUser? myUser = Provider.of<MyUser?>(context, listen: false);
      final String playerUid = myUser?.uid ?? '';
      if (playerUid.isEmpty) throw Exception("User UID is null or empty");

      // Get the player's profile data
      DocumentSnapshot playerProfile = await FirebaseFirestore.instance
          .collection('player profiles')
          .doc(playerUid)
          .get();

      if (!playerProfile.exists) throw Exception("Player profile not found");

      // Get the opponent's UID from the `lastOpponent` field
      String lastOpponentUid = playerProfile['lastOpponent'];
      if (lastOpponentUid.isEmpty) throw Exception("Opponent UID is missing");

      // Fetch the opponent's profile data
      DocumentSnapshot opponentProfile = await FirebaseFirestore.instance
          .collection('player profiles')
          .doc(lastOpponentUid)
          .get();

      if (!opponentProfile.exists) throw Exception("Opponent profile not found");

      // Randomly select one of the forfeits
      List<String> forfeits = [
        opponentProfile['forfeit1'],
        opponentProfile['forfeit2'],
        opponentProfile['forfeit3'],
      ];
      String randomForfeit = forfeits[Random().nextInt(forfeits.length)];

      // Update the forfeit text
      setState(() {
        forfeitText = randomForfeit;
        isLoading = false;
      });
    } catch (error) {
      print("Error fetching opponent forfeit: $error");
      setState(() {
        forfeitText = "Error loading forfeit";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
     return Scaffold(
        backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
        body: Stack(
          children: [
            // rockframe positioned at the top
            Positioned(
              top: -85.0.h,
              left: 0.0.w,
              right: 0.0.w,
              child: Image.asset(
                'assets/images/rockframe3.png',
                width: 645.w,
                height: 900.h,
                
              ),
            ),
      
                  // "Forfeit" text inside a styled box
              Positioned(
                top: 145.h,
                left: 55.w,
                child: Container(
                  width: 300.w, // Define the box width
                  height: 150.h, // Define the box height
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 0, 0, 0).withOpacity(0.5), // Semi-transparent black background
                    borderRadius: BorderRadius.circular(10), // Rounded corners
                    border: Border.all(
                      color: const Color.fromARGB(255, 255, 255, 255), // White border
                      width: 2.0,
                    ),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w), // Add padding inside the box
                  child: Center(
                    child: Text(
                      isLoading ? "Loading forfeit..." : forfeitText,
                      textAlign: TextAlign.center, // Centers the text within the box
                      maxLines: 3, // Allow up to 3 lines
                      overflow: TextOverflow.ellipsis, // Handles overflow text gracefully
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 30.sp, // Adjusted to ensure readability with multiline text
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                        decorationColor: const Color.fromARGB(255, 255, 255, 255),
                        decorationThickness: 1.0.sp,
                        shadows: [
                          Shadow(
                            offset: Offset(2.0.w, 2.0.h),
                            blurRadius: 3.0.sp,
                            color: const Color.fromARGB(255, 0, 0, 0),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),


                        
            
            // Button that opens the spool rules dialogue box and when confirmed calls the method for capturing video
            Positioned(
              top: 350.0.h,
              left: 130.5.w,
              child: ElevatedButton(
                onPressed: () => showDialog<String>(                     // alert pop up box when pressed
                  context: context,
                  builder: (BuildContext context) => AlertDialog(
                    title: Center(  
                      child: Text(
                        'Spool Rules',
                        style: TextStyle(fontSize: 24), 
                      ),
                    ),
                    content: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Please confirm that your spool does not involve:',
                          style: TextStyle(fontSize: 14), 
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10.0), 
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: '\n• ',
                                  style: TextStyle(fontSize: 18, color: Colors.black), 
                                ),
                                TextSpan(
                                  text: 'Extortion\n',
                                  style: TextStyle(fontSize: 14, color: Colors.black), 
                                ),
                                TextSpan(
                                  text: '\n• ',
                                  style: TextStyle(fontSize: 18, color: Colors.black), 
                                ),
                                TextSpan(
                                  text: 'Nudity\n',
                                  style: TextStyle(fontSize: 14, color: Colors.black), 
                                ),
                                TextSpan(
                                  text: '\n• ',
                                  style: TextStyle(fontSize: 18, color: Colors.black), 
                                ),
                                TextSpan(
                                  text: 'Risk to life\n',
                                  style: TextStyle(fontSize: 14, color: Colors.black), 
                                ),
                                TextSpan(
                                  text: '\n• ',
                                  style: TextStyle(fontSize: 18, color: Colors.black), 
                                ),
                                TextSpan(
                                  text: 'Any other dangerous, reckless or \n   illegal behaviours',
                                  style: TextStyle(fontSize: 14, color: Colors.black), 
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    actions: <Widget>[
                      TextButton(
                        onPressed: () => Navigator.pop(context, 'Cancel'),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed:(){
                          Navigator.pop(context, 'Confirm');
                            cameraFile();
                        }, 
                        child: const Text('Confirm'),
                      ),
                    ],
                  ),
                ),
                child: const Text('Upload Spool'),
              ),
            ),
      
            if (isUploading)                        // calls uploading progress indicator
            Center(
              child: LinearProgressIndicator(),
            ),
      
      
            // Buttons to select and upload files
            /*Positioned(
              top: 400.0.h,
              left: 120.5.w,
              child: Column(
                children: [
                  if (pickedFile != null)
                    Container(
                      color: Colors.blue[100],
                      child: Center(
                        child: Text(pickedFile!.name),
                      ),
                    ),
                  ElevatedButton(
                    onPressed: selectFile,
                    child: const Text('Select File'),
                  ),
                  SizedBox(height: 32.h),
                  ElevatedButton(
                    onPressed: uploadFile,
                    child: const Text('Upload File'),
                  ),
                  SizedBox(height: 32.h),
                  if (uploadTask != null) buildProgress(),
                ],
              ),
            ), 
            */
      
            // Cancel boulder, text and link to screen 5 (home)
            Positioned(
              bottom: 32.h,
              left: 0.w,
              child: Stack(
                children: [
                  Image.asset(
                    'assets/images/boulder_link_sc1.png',
                    width: 180.0.w,
                    height: 180.0.h,
                  ),
                  Positioned(
                    top: 75.h,
                    left: 65.w,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Screen5(uid: FirebaseAuth.instance.currentUser!.uid)),
                        );
                      },
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          fontFamily: 'KyivTypeTitling',
                          color: const Color.fromARGB(255, 255, 255, 255),
                          fontSize: 24.sp,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              offset: Offset(2.0.w, 2.0.h),
                              blurRadius: 3.0.sp,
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
      
            // Continue boulder, text. Can only continue when uploaded!
            Positioned(
              bottom: 32.h,
              right: 30.w,
              child: Stack(
                children: [
                  Image.asset(
                    'assets/images/boulder_link_sc1.png',
                    width: 180.0.w,
                    height: 180.0.h,
                  ),
                  Positioned(
                    top: 75.h,
                    left: 50.w,
                    child: Text(
                      "Continue",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(
                            offset: Offset(2.0.w, 2.0.h),
                            blurRadius: 3.0.sp,
                            color: Color.fromARGB(255, 0, 0, 0),
                          ),
                        ],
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


    // custom method to upload and navigate to home
  Future<void> cameraFile() async {
    final picker = ImagePicker();
    final XFile? pickedFile = await picker.pickVideo(
      source: ImageSource.camera,
      maxDuration: Duration(seconds: 60), // Limits duration of video to 60 seconds
    );
    if (pickedFile == null) return;

    setState(() {
      isUploading = true; // Show a progress indicator
    });

    // Upload the video to Firebase Storage
    final filePath = 'testfolder/${pickedFile.name}';
    final file = File(pickedFile.path);

    final ref = FirebaseStorage.instance.ref().child(filePath);

    final uploadTask = ref.putFile(
      file,
      SettableMetadata(
        cacheControl: 'public, max-age=3600',
        contentType: 'video/mp4',
      ),
    );

    final snapshot = await uploadTask.whenComplete(() {});
    final urlDownload = await snapshot.ref.getDownloadURL();
    print('Download Link: $urlDownload');

    try {
      // Update current user's profile with the uploaded video URL
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId != null) {
        final databaseService = DatabaseService(uid: userId);

        // Add the video URL to the 'spoolsMade' field in the current user's profile
        await databaseService.playerProfiles.doc(userId).update({
          'spoolsMade': FieldValue.arrayUnion([urlDownload]),
        });

        // Fetch 'lastOpponent' field from the current user's profile
        final userDoc = await databaseService.playerProfiles.doc(userId).get();
        final lastOpponentId = (userDoc.data() as Map<String, dynamic>)['lastOpponent'];

        if (lastOpponentId != null) {
          // Update the last opponent's 'spoolsToVerify' field
          await databaseService.playerProfiles.doc(lastOpponentId).update({
            'spoolsToVerify': FieldValue.arrayUnion([urlDownload]),
          });
        }
      }
    } catch (e) {
      print('Failed to update user or opponent profile: $e');
    }

    setState(() {
      isUploading = false; // Hide the progress indicator
    });

    // Show success dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Upload Successful'),
          content: Text('Your video has been uploaded and added to your profile and opponent\'s profile.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Dismiss the dialog
                // Navigate to Screen5 after dialog is dismissed
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        Screen5(uid: FirebaseAuth.instance.currentUser?.uid ?? ''),
                  ),
                );
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }
}