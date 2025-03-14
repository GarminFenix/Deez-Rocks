import 'package:flutter/material.dart';
import 'screen6a.dart';
import 'screen5.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:math' as math;
import 'package:http/http.dart' as http;

class Screen7 extends StatefulWidget {
  const Screen7({super.key});

  @override
  _Screen7State createState() => _Screen7State();
}

class _Screen7State extends State<Screen7> {
  VideoPlayerController? _controller; // Changed from late to nullable
  bool isLoading = true;
  bool isFlagging = false; // New state variable
  ListResult? videoFiles;
  List<Reference> videoReferences = [];
  String? nextPageToken;
  int currentVideoIndex = 0;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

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

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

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

  // Function to flag and move the video
  Future<void> _flagAndMoveVideo(Reference videoRef) async {
    setState(() {
      isFlagging = true; // Show progress indicator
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

  // Flag pop-up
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [
          // Large background boulder
          Positioned(
            top: -60.h,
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
            top: 110.h,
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
            bottom: 20.0.h,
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
            bottom: 20.0.h,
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
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Screen5()), // Ensure it navigates back to LandScreen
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
        ],
      ),
    );
  }
}
