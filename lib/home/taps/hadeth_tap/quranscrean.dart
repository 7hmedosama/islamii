import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamii/home/hadith/model/hadeth_model.dart';
import 'package:islamii/home/taps/hadeth_tap/hadeth_datiles.dart';

class hadethscrean extends StatefulWidget {
  const hadethscrean({super.key});
  @override
  State<hadethscrean> createState() => _hadethscreanState();
}

class _hadethscreanState extends State<hadethscrean> {
  List<hadethmodel> hadeths = [];
  @override
  void initState() {
    super.initState();
    readHadethFile();
  }

  @override
  Widget build(BuildContext context) {
    if (hadeths.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        Image.asset('assets/images/img_header.png'),
        CarouselSlider.builder(
          itemCount: hadeths.length,
          itemBuilder: (BuildContext context, int itemindex, int pageviewindex) {
            final hadeth = hadeths[itemindex];
            return InkWell(
              onTap: () {
                Navigator.of(context).pushNamed(HadethDatiles.routeName,
                    arguments: hadeth);
              },
              child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: AssetImage('assets/images/a.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      hadeth.title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 16),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          hadeth.content.join('\n'),
                          textAlign: TextAlign.right,
                          style: TextStyle(
                              color: Colors.white, fontSize: 18, height: 1.6),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          options: CarouselOptions(
            height: 450,
            viewportFraction: .75,
            enlargeCenterPage: true,
          ),
        ),
      ],
    );
  }

  Future<void> readHadethFile() async {
    List<hadethmodel> loaded = [];
    for (int i = 1; i <= 10; i++) {
      String hadethcontent = await rootBundle.loadString('assets/files/$i.txt');
      List<String> hadethlines = hadethcontent.split('\n');
      String hadethTitle = hadethlines.isNotEmpty ? hadethlines[0] : '';
      if (hadethlines.isNotEmpty) hadethlines.removeAt(0);
      hadethmodel hadeth = hadethmodel(hadethTitle, hadethlines);
      loaded.add(hadeth);
    }
    setState(() {
      hadeths = loaded;
    });
  }
}
