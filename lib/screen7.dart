import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'screen6a.dart';
import 'screen5.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:math' as math;
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:comment_box/comment/comment.dart';


                      // THIS IS THE SPOOLS SCREEN
class Screen7 extends StatefulWidget {
  const Screen7({super.key});

  @override
  _Screen7State createState() => _Screen7State();
}
                                          // initiailisng the various components on the page                          
class _Screen7State extends State<Screen7> {
  VideoPlayerController? _controller; 
  bool isLoading = true;
  bool isFlagging = false; 
  ListResult? videoFiles;
  List<Reference> videoReferences = [];
  String? nextPageToken;
  int currentVideoIndex = 0;
  final formKey = GlobalKey<FormState>(); 
  final TextEditingController commentController = TextEditingController(); 
  List<Map<String, String>> filedata = [ // Example comment data
    {
      'name': 'Alice',
      'pic': 'https://example.com/user1.jpg',
      'message': 'This is a sample comment!',
      'date': '2023-01-01 10:00:00'
    },
  ];


  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

                        // loading and playing videos from firebase logic
  Future<void> _initializeVideo() async {
    try {
      // Get the list of files in the testfolder bucket
      videoFiles = await FirebaseStorage.instance.ref('testfolder').list(const ListOptions(maxResults: 10)); // Load 10 files at a time
      videoReferences.addAll(videoFiles?.items ?? []);
      nextPageToken = videoFiles?.nextPageToken;

      if (videoReferences.isNotEmpty) {
        // Get the download URL for the first video
        final videoUrl = await videoReferences[currentVideoIndex].getDownloadURL();

        _controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl));
        _controller?.addListener(() {
          if (_controller != null && _controller!.value.isInitialized) {
            setState(() {
              isLoading = false;
            });
          }
        });
        await _controller?.initialize();
        setState(() {}); // Update the UI after initializing the controller
        _controller?.play();
      } else {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      print('Error loading video: $e');
      setState(() {
        isLoading = false;
      });
    }
  }


  @override                   // stops video playback, releases resources, ensuring no memory leaks
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
                              // video player logic cont.
  Future<void> _playNextVideo() async {
    if (currentVideoIndex < videoReferences.length - 1) {
      currentVideoIndex++;
      final nextVideoUrl = await videoReferences[currentVideoIndex].getDownloadURL();
      _controller = VideoPlayerController.networkUrl(Uri.parse(nextVideoUrl));
      await _controller?.initialize();
      setState(() {});
      _controller?.play();
    } else if (nextPageToken != null) {
      // Load more videos if available
      videoFiles = await FirebaseStorage.instance.ref('testfolder').list(ListOptions(maxResults: 10, pageToken: nextPageToken));
      videoReferences.addAll(videoFiles?.items ?? []);
      nextPageToken = videoFiles?.nextPageToken;

      if (videoReferences.isNotEmpty && currentVideoIndex < videoReferences.length - 1) {
        currentVideoIndex++;
        final nextVideoUrl = await videoReferences[currentVideoIndex].getDownloadURL();
        _controller = VideoPlayerController.networkUrl(Uri.parse(nextVideoUrl));
        await _controller?.initialize();
        setState(() {});
        _controller?.play();
      }
    }
  }


  // Logic to flag and move videos from testfolder to flagged bucket. Does this by deleting and uploading
  Future<void> _flagAndMoveVideo(Reference videoRef) async {
    setState(() {
      isFlagging = true;        // shows progress indicator
    });
    try {
      final videoUrl = await videoRef.getDownloadURL();
      final newRef = FirebaseStorage.instance.ref('flagged/${videoRef.name}');
      
      // Get the video data from the download URL
      final videoData = await http.get(Uri.parse(videoUrl));
      if (videoData.statusCode == 200) {
        await newRef.putData(videoData.bodyBytes);
        await videoRef.delete();
        print('Video moved to flagged folder');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Video flagged and moved successfully!')),
        );
        _playNextVideo(); // Play the next video
      } else {
        throw Exception('Failed to download video');
      }
    } catch (e) {
      print('Error moving video: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error flagging video')),
      );
    } finally {
      setState(() {
        isFlagging = false; // Hide progress indicator
      });
    }
  }


  // Flag pop-up logic
  void _showFlagDialog() {
    _controller?.pause(); // Pause the video

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Flag Video'),
          content: Text('Are you sure you want to flag this video?'),
          actions: [
            TextButton(
              onPressed: () {
                _controller?.play(); // Resume video if cancelled
                Navigator.of(context).pop();
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _flagAndMoveVideo(videoReferences[currentVideoIndex]);
              },
              child: Text('Flag'),
            ),
          ],
        );
      },
    );
  }


                              // share video logic
          // Gets the video playing on the screen hence currentVideoIndex
  Future<void> _shareVideo() async {
    if (videoReferences.isNotEmpty){
      final videoUrl = await videoReferences[currentVideoIndex].getDownloadURL();
      final tempDir = await getTemporaryDirectory();
      final localFile = File('${tempDir.path}/video.mp4');

      // download the video 
      final response = await http.get(Uri.parse(videoUrl));
      await localFile.writeAsBytes(response.bodyBytes);

      // create an Xfile, shareFile not working
      final xFile = XFile(localFile.path);

      // share the video
      await Share.shareXFiles([xFile], text: 'Check out this video from Deez Rocks!');
    }
  }


          // comment box logic
Future<void> _commentBox() async {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          padding: EdgeInsets.all(10),
          color: Colors.white,
          child: CommentBox(
            userImage: CommentBox.commentImageParser(
                imageURLorPath: "assets/img/userpic.jpg"),
            child: commentChild(filedata),
            labelText: 'Write a comment...',
            errorText: 'Comment cannot be blank',
            withBorder: false,
            sendButtonMethod: () {
              if (formKey.currentState!.validate()) {
                setState(() {
                  var value = {
                    'name': 'New User',
                    'pic':
                        'https://example.com/newuser.jpg',
                    'message': commentController.text,
                    'date': DateTime.now().toString(),
                  };
                  filedata.insert(0, value); // Add the new comment to the list
                });
                commentController.clear();
                FocusScope.of(context).unfocus();
              } else {
                print("Not validated");
              }
            },
            formKey: formKey,
            commentController: commentController,
            backgroundColor: Color.fromARGB(128, 0, 0, 0),
            textColor: Colors.white,
            sendWidget:
                Icon(Icons.send_sharp, size: 30, color: Colors.white),
          ),
        );
      },
    );
  }

Widget commentChild(List<Map<String, String>> data) {
  return ListView.builder(
    itemCount: data.length,
    itemBuilder: (context, index) {
      return ListTile(
        leading: CircleAvatar(
          backgroundImage: CommentBox.commentImageParser(imageURLorPath: data[index]['pic']!),
        ),
        title: Text(data[index]['name']!),
        subtitle: Text(data[index]['message']!),
        trailing: Text(data[index]['date']!, style: TextStyle(fontSize: 10)),
      );
    },
  );
}

  
      
  

                          // main body of widgets
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [
          // Large background boulder
          Positioned(
            top: -30.h,
            left: -50.w,
            child: Container(
              width: 1.sw + 100.w,
              height: 700.h,
              child: Image.asset(
                'assets/images/large_back_boulder.png',
              ),
            ),
          ),

          // Video playback from cloud. Needs to be repositioned, but position widget messes it!!!!!!
          Center(
            child: isLoading
                ? CircularProgressIndicator()
                : _controller != null && _controller!.value.isInitialized
                    ? FractionallySizedBox(
                        widthFactor: 0.7,
                        heightFactor: 0.4,
                        child: AspectRatio(
                          aspectRatio: _controller!.value.aspectRatio,
                          child: Transform.rotate(
                            angle: math.pi /-2,
                            child: VideoPlayer(_controller!),
                          ),
                        ),
                      )
                    : Text('Error loading video'),
          ),

          // Show progress indicator while flagging
          if (isFlagging)
            Center(
              child: CircularProgressIndicator(),
            ),


          // "Spools" title text
          Positioned(
            top: 140.h,
            left: 120.w,
            child: Text(
              "Spools",
              style: TextStyle(
                fontFamily: 'KyivTypeTitling',
                color: const Color.fromARGB(255, 255, 255, 255),
                fontSize: 48.sp,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationColor: Color.fromARGB(255, 255, 255, 255),
                decorationThickness: 1.0.sp,
                // drop shadow effect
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



          // Flag boulder, text and link to flag pop-up sequence
          Positioned(
            left: -45.0.w,
            bottom: -10.0.h,
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/boulder_link_sc1.png',
                  width: 184.0.w,
                  height: 184.0.h,
                ),
                Positioned(
                  top: 75.h,
                  left: 75.w,
                  child: GestureDetector(
                    onTap: _showFlagDialog,
                    child: Text(
                      "Flag",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        // drop shadow effect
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


          // Verify boulder, text and link to the next video
          Positioned(
            right: -13.0.w,
            bottom: -10.0.h,
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/boulder_link_sc1.png',
                  width: 184.0.w,
                  height: 184.0.h,
                ),
                Positioned(
                  top: 75.h,
                  left: 75.w,
                  child: GestureDetector(
                    onTap: () {
                      _playNextVideo();                               // plays the next video in the bucket when verified
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Video Verified!')),
                      );
                    },
                    child: Text(
                      "Verify",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        // drop shadow effect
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

          // Home rock, text and link
          Positioned(
            bottom: -50.0.h,
            right: 100.0.w,
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/homerock.png',
                  width: 184.0.w,
                  height: 184.0.h,
                ),
                Positioned(
                  top: 75.h,
                  left: 50.w,
                  child: GestureDetector(
                    onTap: () {
                      _controller?.pause(); 
                      
                      final user = FirebaseAuth.instance.currentUser;  
                      if(user != null) {                // pauses video when home pressed
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Screen5(uid: user.uid),
                        ), // Ensure it navigates back to home screen
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                         const SnackBar(
                          content: Text('Error: No authenticated user found.')),
                      );
                    }
                   },
                    child: Text(
                      "Home",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        // drop shadow effect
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

          
          // share to other platforms button
          Positioned(
            height: 50,
            width: 50,
            top: 480,
            right: 110,
            child: IconButton(
              onPressed: _shareVideo, 
              icon: Icon(Icons.share, color: Colors.white,) 
              ),
          ), 
            

          // comment box pop up
          Positioned(
            height: 100,
            width: 100,
            top: 456,
            right: 160,
            child: IconButton(
              onPressed: _commentBox,
              icon: Icon(Icons.comment, color: Colors.white,)
              ),
            ),
          
          




          // TEMP BUTTON TO NAV TO UPLOAD
          Positioned(
            child: ElevatedButton(
              onPressed:(){
                Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Screen6a()), 
              );
              },
              child: Text('Temp upload button'),
              ),
            ),
        ],
      ),
    );
  }
}
