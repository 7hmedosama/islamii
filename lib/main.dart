import 'package:flutter/material.dart';
import 'package:islamii/home/splash_screan.dart';
import 'package:islamii/home/taps/hadeth_tap/hadeth_datiles.dart';
import 'package:islamii/home/taps/quran_tap/suraditails.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // darkTheme: ThemeData(),
      theme: ThemeData(scaffoldBackgroundColor: Colors.transparent),
      home: SplashScrean(),

      routes: {
        Suraditails.routeName: (context) => Suraditails(),
        HadethDatiles.routeName: (context) => HadethDatiles(),

      },
    );
  }
}
