import 'dart:math';

import 'package:flutter/material.dart';
import 'package:islamii/home/taps/hadeth_tap/quranscrean.dart';
import 'package:islamii/home/taps/quran_tap/quranscrean.dart';
import 'package:islamii/home/taps/radio_tap/quranscrean.dart';
import 'package:islamii/home/taps/sepha_tap/quranscrean.dart';
import 'package:islamii/home/taps/time_tap/quranscrean.dart';

class Homescrean extends StatefulWidget {
  @override
  State<Homescrean> createState() => _HomescreanState();
}

class _HomescreanState extends State<Homescrean> {
  int selectedindex = 0;
  List<String> backgroundimages = [
    'assets/images/quran.png',
    'assets/images/hadeth.png',
    'assets/images/sepha.png',
    'assets/images/radio.png',
    'assets/images/time.png',
  ];
  List<Widget> taps = [
    Quranscrean(),
    hadethscrean(),
    sephascrean(),
    radioscrean(),
    timescrean(),
  ];

  @override
  Widget build(BuildContext context) {
    return (Scaffold(
      body: Stack(
        children: [
          Image.asset(
            backgroundimages[selectedindex],
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.fill,
          ),
          Scaffold(
            bottomNavigationBar: BottomNavigationBar(
              backgroundColor: const Color.fromARGB(225, 244, 174, 34),
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.black,
              currentIndex: selectedindex,
              onTap: (index) {
                selectedindex = index;
                setState(() {});
              },

              items: [
                BottomNavigationBarItem(
                  icon: binss(index: 0, imagename: 'ic_quran'),
                  label: "quran",
                ),
                BottomNavigationBarItem(
                  icon: binss(index: 1, imagename: 'book'),
                  label: "book",
                ),
                BottomNavigationBarItem(
                  icon: binss(index: 2, imagename: 'ic_sebha'),
                  label: "sebha",
                ),
                BottomNavigationBarItem(
                  icon: binss(index: 3, imagename: 'ic_time'),
                  label: "time",
                ),
                BottomNavigationBarItem(
                  icon: binss(index: 4, imagename: 'ic_radio'),
                  label: "radio",
                ),
              ],
            ),
            body: taps[selectedindex],
          ),
        ],
      ),
    ));
  }

  Widget binss({required int index, required String imagename}) {
    return selectedindex == index
        ? Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(66),
              color: Color.fromARGB(255, 183, 147, 95),
            ),
            padding: EdgeInsets.symmetric(horizontal: 22, vertical: 5),
            child: ImageIcon(AssetImage('assets/images/bottom/$imagename.png')),
          )
        : ImageIcon(AssetImage('assets/images/bottom/$imagename.png'));
  }
}
