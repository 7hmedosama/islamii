import 'package:flutter/material.dart';
import 'package:islamii/home/hadith/model/hadeth_model.dart';

class HadethDatiles extends StatelessWidget {
  static const String routeName = 'HadethDatiles';
  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)!.settings.arguments as hadethmodel;
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color.fromARGB(255, 131, 117, 29)),
      body: Stack(
        children: [
          Image.asset(
            'assets/images/suraback.jpg',
            fit: BoxFit.fill,
            width: double.infinity,
            height: double.infinity,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(
                  args.title,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: args.content.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          args.content[index],
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      );
                    },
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
