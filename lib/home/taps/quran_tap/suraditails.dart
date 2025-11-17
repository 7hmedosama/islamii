import 'package:flutter/material.dart';

class Suraditails extends StatelessWidget {
  static const String routeName = 'Suraditails';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: const Color.fromARGB(255, 243, 247, 23),
        ),
        backgroundColor: Colors.black,
        centerTitle: true,
        title: Text(
          'Al-Fatiha',
          style: TextStyle(color: const Color.fromARGB(255, 230, 230, 18)),
        ),
      ),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          Image.asset(
            'assets/images/suraback.jpg',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.fill,
          ),
          Column(
            children: [
              Text(
                ' الفاتحه',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
              Text(
                "الحمددلله رب العالمين \nالرحمن الرحيم \nمالك يوم الدين \nإياك نعبد وإياك نستعين \nاهدنا الصراط المستقيم \nصراط الذين أنعمت عليهم غير المغضوب عليهم ولا الضالين",
                style: TextStyle(fontSize: 30, color: Colors.white),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
