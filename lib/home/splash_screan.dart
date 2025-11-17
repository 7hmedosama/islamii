import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:islamii/home/homescrean.dart';

class SplashScrean extends StatefulWidget {
  // static const String routeName = 'HomeScreen';

  @override
  State<SplashScrean> createState() => _SplashScreanState();
}

class _SplashScreanState extends State<SplashScrean> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
          Image.asset(
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.fill,
                'assets/images/Splash_Screen.png',
              )
              .animate(
                onComplete: (v) {
                  Navigator.pushReplacement(
                    context,
                    CupertinoPageRoute(builder: (context) => Homescrean()),
                  );
                },
              )
              .fadeOut(delay: 1.seconds, duration: 1.seconds),
    );
  }
}
