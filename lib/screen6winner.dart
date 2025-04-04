import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'screen7.dart';

// Screen 6 winner screen
class Screen6Winner extends StatefulWidget {
  const Screen6Winner({super.key});

  @override
  _Screen6WinnerState createState() => _Screen6WinnerState();
}

class _Screen6WinnerState extends State<Screen6Winner> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Initialize the animation controller and animation
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: 20).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    // Start the animation
    _controller.repeat(reverse: true);

    // Navigate to Screen7 after 1 second
    Future.delayed(const Duration(seconds: 3), () {
      _navigateToScreen7();
    });
  }

  void _navigateToScreen7() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const Screen7()),
    );
  }

  @override
  void dispose() {
    // Dispose the animation controller
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [
          // Large background boulder
          Positioned(
            top: -0.h,
            left: -50.w,
            child: Container(
              width: 1.sw + 100.w,
              height: 700.h,
              child: Image.asset(
                'assets/images/large_back_boulder.png',
              ),
            ),
          ),

          // Winner Title text with bounce animation
          Positioned(
            top: 300.h,
            left: 100.w,
            child: AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, _animation.value),
                  child: child,
                );
              },
              child: Text(
                "Winner!!!",
                style: TextStyle(
                  fontFamily: 'KyivTypeTitling',
                  color: const Color.fromARGB(255, 255, 255, 255),
                  fontSize: 48.sp,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.underline,
                  decorationColor: const Color.fromARGB(255, 255, 255, 255),
                  decorationThickness: 1.0.sp,
                  // Drop shadow effect
                  shadows: [
                    Shadow(
                      offset: Offset(2.w, 2.h),
                      blurRadius: 3.sp,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
