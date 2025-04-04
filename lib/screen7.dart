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
import 'database.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';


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
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController commentController = TextEditingController();


  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  


                        // loading and playing videos from firebase logic
  Future<void> _initializeVideo() async {
  try {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) {
      throw Exception('No user is logged in.');
    }

    // Fetch the current user's profile and spoolsToVerify list
    final userDoc = await FirebaseFirestore.instance
        .collection('player profiles')
        .doc(userId)
        .get();

    final spoolsToVerify =
        (userDoc.data() as Map<String, dynamic>)['spoolsToVerify']
            as List<dynamic>?;

    if (spoolsToVerify != null && currentVideoIndex < spoolsToVerify.length) {
      // Load video from spoolsToVerify
      final videoUrl = spoolsToVerify[currentVideoIndex];
      print('Loading video URL from spoolsToVerify: $videoUrl');

      _controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl));
      _controller?.addListener(() {
        if (_controller != null && _controller!.value.isInitialized) {
          setState(() {
            isLoading = false;
          });
        }
      });

      await _controller?.initialize();
      setState(() {});
      _controller?.play();
    } else {
      // Load video from Firebase Storage bucket
      print('No videos in spoolsToVerify. Falling back to Firebase Storage bucket.');

      videoFiles = await FirebaseStorage.instance
          .ref('testfolder')
          .list(const ListOptions(maxResults: 10));
      videoReferences.addAll(videoFiles?.items ?? []);
      nextPageToken = videoFiles?.nextPageToken;

      if (videoReferences.isNotEmpty) {
        final videoUrl = await videoReferences[0].getDownloadURL();
        currentVideoIndex = 0;

        _controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl));
        _controller?.addListener(() {
          if (_controller != null && _controller!.value.isInitialized) {
            setState(() {
              isLoading = false;
            });
          }
        });

        await _controller?.initialize();
        setState(() {});
        _controller?.play();
      } else {
        setState(() {
          isLoading = false;
        });
      }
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
  try {
    _controller?.dispose();
    _controller = null;

    // Check for videos in spoolsToVerify first
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) throw Exception('No user is logged in.');

    final userDoc = await FirebaseFirestore.instance
        .collection('player profiles')
        .doc(userId)
        .get();

    final spoolsToVerify =
        (userDoc.data() as Map<String, dynamic>)['spoolsToVerify']
            as List<dynamic>?;

    if (spoolsToVerify != null && currentVideoIndex < spoolsToVerify.length) {
      currentVideoIndex++;
      final videoUrl = spoolsToVerify[currentVideoIndex];
      print('Playing next video from spoolsToVerify: $videoUrl');

      // Initialize the next video
      _controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl));
      await _controller?.initialize();
      setState(() {});
      _controller?.play();
    } else {
      print('Switching to testfolder bucket videos.');
      currentVideoIndex = 0;
      await _initializeVideo();
    }
  } catch (e) {
    print("Error playing next video: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error loading the next video.")),
    );
  }
}





// logic to credit 15 rockdollars to maker's account and remove from viewer's spoolstoverify list

Future<void> onVerify() async {
  try {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) {
      throw Exception("No user is logged in.");
    }

    // Fetch the current user's profile
    final userDoc = await FirebaseFirestore.instance
        .collection('player profiles')
        .doc(userId)
        .get();

    final spoolsToVerify =
        (userDoc.data() as Map<String, dynamic>)['spoolsToVerify']
            as List<dynamic>?;
    if (spoolsToVerify == null || spoolsToVerify.isEmpty) {
      print("No more videos to verify.");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("No more videos to verify.")),
      );

      // Play next video from the `testfolder` bucket
      await _playNextVideo();
      return;
    }

    final videoUrl = spoolsToVerify[currentVideoIndex];

    // Get creator UID from the video metadata
    final videoMeta = await FirebaseFirestore.instance
        .collection('videos')
        .doc(videoUrl)
        .get();

    if (!videoMeta.exists) {
      print("Video metadata not found for URL: $videoUrl");
      throw Exception("Video metadata not found.");
    }

    final creatorUid = videoMeta['creatorUid'] as String?;
    if (creatorUid == null) {
      print("Creator UID is missing in video metadata.");
      throw Exception("Creator UID is missing.");
    }

    // Credit 15 rockdollars to the creator
    await FirebaseFirestore.instance
        .collection('player profiles')
        .doc(creatorUid)
        .update({
      'rockDollars': FieldValue.increment(15),
    });
    print("Credited 15 rockdollars to $creatorUid");

    // Remove video from the user's spoolsToVerify list
    await FirebaseFirestore.instance
        .collection('player profiles')
        .doc(userId)
        .update({
      'spoolsToVerify': FieldValue.arrayRemove([videoUrl]),
    });
    print("Removed video $videoUrl from spoolsToVerify list.");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Video Verified! 15 rockdollars credited to the creator.")),
    );

    // Increment index and load next video
    currentVideoIndex++;
    await _initializeVideo();
  } catch (e) {
    print("Error verifying video: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error verifying video.")),
    );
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
      return FractionallySizedBox(
        heightFactor: 0.5,
        child: StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance
              .collection('player profiles')
              .doc(FirebaseAuth.instance.currentUser?.uid)
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData || snapshot.data == null) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            // Extract the user's profile data from Firestore
            final userData = snapshot.data!.data() as Map<String, dynamic>?;
            final userName = userData?['username'] ?? 'Anonymous';
            final userAvatar = userData?['profilePicture'] ?? 'https://example.com/default-avatar.jpg';

            return Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(userAvatar),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        userName,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: commentChild(),
                  ),
                  Form(
                    key: formKey, // Attach the formKey here
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: commentController,
                            decoration: InputDecoration(
                              hintText: "Write a comment...",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            validator: (value) =>
                                value!.isEmpty ? "Comment cannot be blank" : null,
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () async {
                            print('Post button pressed');
                            if (formKey.currentState != null &&
                                formKey.currentState!.validate()) {
                              print('Form validated, attempting to post comment...');
                              try {
                                await FirebaseFirestore.instance.collection('comments').add({
                                  'username': userName,
                                  'profilePicture': userAvatar,
                                  'message': commentController.text,
                                  'date': DateTime.now().toString(),
                                }).then((value) {
                                  print('Comment successfully added with ID: ${value.id}');
                                }).catchError((error) {
                                  print('Error adding comment: $error');
                                });
                                commentController.clear();
                                FocusScope.of(context).unfocus();
                              } catch (e) {
                                print('Unexpected error adding comment: $e');
                              }
                            } else {
                              print('Form validation failed or formKey is null.');
                            }
                          },
                          child: const Text("Post"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    },
  );
}




Widget commentChild() {
  return StreamBuilder<QuerySnapshot>(
    stream: FirebaseFirestore.instance
        .collection('comments') // Replace with your comments collection
        .snapshots(),
    builder: (context, snapshot) {
      if (!snapshot.hasData) {
        return Center(child: CircularProgressIndicator());
      }

      // Extract comments from the snapshot
      final comments = snapshot.data!.docs.map((doc) {
        return {
          'name': doc['username'],
          'pic': doc['profilePicture'],
          'message': doc['message'],
          'date': doc['date'],
        };
      }).toList();

      return ListView.builder(
        itemCount: comments.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(comments[index]['pic']!), // User profile picture
            ),
            title: Text(comments[index]['name']!), // Username
            subtitle: Text(comments[index]['message']!), // Comment message
            trailing: Text(
              comments[index]['date']!, // Timestamp
              style: TextStyle(fontSize: 10),
            ),
          );
        },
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


          // Verify boulder, text, and link to the next video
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
                    onTap: () async {
                      try {
                        // Fetch the current user ID
                        final userId = FirebaseAuth.instance.currentUser?.uid;
                        if (userId == null) {
                          throw Exception("Error: User not logged in.");
                        }

                        // Fetch the user's profile and spoolsToVerify list
                        final userDoc = await FirebaseFirestore.instance
                            .collection('player profiles')
                            .doc(userId)
                            .get();

                        final spoolsToVerify =
                            (userDoc.data() as Map<String, dynamic>)['spoolsToVerify']
                                as List<dynamic>?;

                        if (spoolsToVerify != null &&
                            spoolsToVerify.isNotEmpty &&
                            spoolsToVerify.contains(currentVideoIndex)) {
                          // Video is in the spoolsToVerify list, perform verification logic
                          await onVerify();
                        } else {
                          // Play the next video in the bucket if not in spoolsToVerify
                          await _playNextVideo();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Video Verified!')),
                          );
                        }
                      } catch (e) {
                        print("Error in Verify button logic: $e");
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Error: Unable to process verification.")),
                        );
                      }
                    },
                    child: Text(
                      "Verify",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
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
                      _controller?.pause();                   // pauses video when home pressed
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Screen5(uid: FirebaseAuth.instance.currentUser?.uid ?? '')), // Ensure it navigates back to home screen
                      );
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
          
          




          
        ],
      ),
    );
  }
}
