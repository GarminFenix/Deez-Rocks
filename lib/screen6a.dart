import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'screen5.dart';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

class Screen6a extends StatefulWidget {
  const Screen6a({super.key});

  @override
  _Screen6aState createState() => _Screen6aState();
}

class _Screen6aState extends State<Screen6a> {
  PlatformFile? pickedFile;
  UploadTask? uploadTask;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [
          // rockframe positioned at the top
          Positioned(
            top: -40.0,
            left: 0.0,
            right: 0.0,
            child: Image.asset(
              'assets/images/rockframe.png',
              width: 645,
              height: 998,
              fit: BoxFit.contain,
            ),
          ),

          // "Forfeit" text
          Positioned(
            top: 145,
            left: 120.5,
            child: Text(
              "Forfeit",
              style: TextStyle(
                fontFamily: 'KyivTypeTitling',
                color: const Color.fromARGB(255, 255, 255, 255),
                fontSize: 48,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationColor: Color.fromARGB(255, 255, 255, 255),
                decorationThickness: 1.0,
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

          // Button to open camera and capture an image
          Positioned(
            top:300.0,
            left: 120.5,
            child:
          ElevatedButton(
            onPressed: cameraFile, 
            child: Text('Open Camera'),
          ),
          ),

          // Buttons to select and upload files
          /*Positioned(
            top: 400.0,
            left: 120.5,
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
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: uploadFile,
                  child: const Text('Upload File'),
                ),
                const SizedBox(height: 32),
                if (uploadTask != null) buildProgress(),
              ],
            ),
          ), 
          */

          // Cancel boulder, text and link to screen 5 (home)
          Align(
            alignment: Alignment(-1.0, 0.85),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/boulder_link_sc1.png',
                  width: 184.0,
                  height: 184.0,
                ),
                Positioned(
                  top: 75,
                  left: 70,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Screen5()),
                      );
                    },
                    child: Text(
                      "Cancel",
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

          // Continue boulder, text. Can only continue when uploaded!
          Align(
            alignment: Alignment(0.75, 0.85),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/boulder_link_sc1.png',
                  width: 184.0,
                  height: 184.0,
                ),
                Positioned(
                  top: 75,
                  left: 50,
                  child: Text(
                    "Continue",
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
      maxDuration: Duration(seconds: 60));              // limits duration of video to 60 seconds
    if (pickedFile == null) return;

    final filePath = 'testfolder/${pickedFile!.name}';
    final file = File(pickedFile!.path!);

    final ref = FirebaseStorage.instance.ref().child(filePath);
    setState(() {
      uploadTask = ref.putFile(
        file,
        SettableMetadata(
          cacheControl: 'public, max-age=3600',
          contentType: 'video/mp4',
        ),
      );
    });


  // custom method to pick the file
  //Future<void> selectFile() async {
    //final result = await FilePicker.platform.pickFiles();
    //if (result == null) return;

    //setState(() {
      //pickedFile = result.files.first;
    //});
  //}

  // custom method to upload the file to firebase
  //Future<void> uploadFile() async {
    //if (pickedFile == null) return;

    //final filePath = 'testfolder/${pickedFile!.name}';
    //final file = File(pickedFile!.path!);

    //final ref = FirebaseStorage.instance.ref().child(filePath);
    //setState(() {
      //uploadTask = ref.putFile(
        //file,
        //SettableMetadata(
          //cacheControl: 'public, max-age=3600',
          //contentType: 'video/mp4',
        //),
      //);
    //});

    final snapshot = await uploadTask!.whenComplete(() {});
    final urlDownload = await snapshot.ref.getDownloadURL();
    print('Download Link: $urlDownload');

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('File uploaded to Firebase successfully.')),
    );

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

    setState(() {
      uploadTask = null;
    });
  }

  // custom build progress widget
  Widget buildProgress() => StreamBuilder<TaskSnapshot>(
        stream: uploadTask?.snapshotEvents,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final data = snapshot.data!;
            double progress = data.bytesTransferred / data.totalBytes;
            return SizedBox(
              height: 50,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey,
                    color: Colors.green,
                  ),
                  Center(
                    child: Text(
                      '${(100 * progress).roundToDouble()}%',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            );
          } else {
            return const SizedBox(height: 50);
          }
        },
      );
}
