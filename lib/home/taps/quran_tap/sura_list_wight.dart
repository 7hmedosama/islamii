import 'package:flutter/material.dart';

class SuraListWight extends StatelessWidget {
  int index;
  String english;
  String arabic;
  int ayahsCount;
  SuraListWight({
    required this.index,
    required this.arabic,
    required this.english,
    required this.ayahsCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Image.asset('assets/images/img_sur_number_frame.png'),
            Text('$index', style: TextStyle(color: Colors.white)),
          ],
        ),
        SizedBox(width: 24),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Text(english, style: TextStyle(color: Colors.white)),
                  Text(
                    '$ayahsCount verses',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              Text(arabic, style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
      ],
    );
  }
}
