import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'screen5.dart';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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

          // "Forfeit" text
          Positioned(
            top: 145.h,
            left: 120.5.w,
            child: Text(
              "Forfeit",
              style: TextStyle(
                fontFamily: 'KyivTypeTitling',
                color: const Color.fromARGB(255, 255, 255, 255),
                fontSize: 48.sp,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationColor: Color.fromARGB(255, 255, 255, 255),
                decorationThickness: 1.0.sp,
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

          // Button that opens the spool rules dialogue box and when confirmed calls the method for capturing video
          Positioned(
            top: 300.0.h,
            left: 120.5.w,
            child: ElevatedButton(
              onPressed: () => showDialog<String>(
                // alert pop up box when pressed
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
                                style: TextStyle(
                                    fontSize: 18, color: Colors.black),
                              ),
                              TextSpan(
                                text: 'Extortion\n',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.black),
                              ),
                              TextSpan(
                                text: '\n• ',
                                style: TextStyle(
                                    fontSize: 18, color: Colors.black),
                              ),
                              TextSpan(
                                text: 'Nudity\n',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.black),
                              ),
                              TextSpan(
                                text: '\n• ',
                                style: TextStyle(
                                    fontSize: 18, color: Colors.black),
                              ),
                              TextSpan(
                                text: 'Risk to life\n',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.black),
                              ),
                              TextSpan(
                                text: '\n• ',
                                style: TextStyle(
                                    fontSize: 18, color: Colors.black),
                              ),
                              TextSpan(
                                text:
                                    'Any other dangerous, reckless or \n   illegal behaviours',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.black),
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
                      onPressed: () {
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

          if (isUploading) // calls uploading progress indicator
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
                    onTap: () async {
                      final user = FirebaseAuth.instance.currentUser;
                      if (user != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Screen5(uid: user.uid)),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content:
                                  Text('Error: No authenticated user found.')),
                        );
                      }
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

  // custom method to capture video from camera and upload it
  Future<void> cameraFile() async {
    final picker = ImagePicker();
    final XFile? pickedFile = await picker.pickVideo(
      source: ImageSource.camera,
      maxDuration:
          Duration(seconds: 60), // limits duration of video to 60 seconds
    );
    if (pickedFile == null) return;

    setState(() {
      isUploading = true;
    });

    // setting path and sending file to firebase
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

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('File uploaded to Firebase successfully.')),
    );

    setState(() {
      isUploading = false;
    });

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Upload Successful'),
          content: Text('Your file has been uploaded successfully.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
