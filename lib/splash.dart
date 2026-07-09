import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final String welcomeText = "Welcome";

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..forward();

    Timer(const Duration(seconds: 5), () {
      if (!mounted) return; 
      Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: CachedNetworkImageProvider(
              "https://wallpapers.com/images/hd/bmw-m4-cityscape-iphone-car-wxit4upc5657urcm.jpg",
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 60),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                int charCount = (_controller.value * welcomeText.length).ceil();
                if (charCount > welcomeText.length) {
                  charCount = welcomeText.length;
                }
                String textToShow = welcomeText.substring(0, charCount);

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      textToShow,
                      style: const TextStyle(
                        color: Color.fromARGB(255, 90, 216, 216),
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                        shadows: [
                          Shadow(
                            blurRadius: 10,
                            color: Colors.black,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: 200,
                      child: LinearProgressIndicator(
                        value: _controller.value,
                        color: const Color.fromARGB(255, 82, 235, 255),
                        backgroundColor: Colors.white24,
                        minHeight: 8,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
