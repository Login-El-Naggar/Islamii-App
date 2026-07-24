import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/model/QuranResources.dart';
import 'package:islami_app/utils/AppStyles.dart';

import '../../../utils/AppAssets.dart';

class SuraWidget extends StatelessWidget {
  final int index;

  const SuraWidget({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Row(
      spacing: width * 0.1,
      children: [
        Stack(
          alignment: AlignmentGeometry.center,
          children: [
            Image.asset(Appassets.vector),
            Text("${index + 1}", style: Appstyles.bold20white),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: height * 0.001,
          children: [
            Text(
              QuranResources.englishQuranSuraName[index],
              style: Appstyles.bold20white,
            ),
            Text(
              "${QuranResources.AyaNumber[index]} verses",
              style: Appstyles.bold14white,
            ),
          ],
        ),

        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              QuranResources.arabicQuranSuraName[index],
              style: Appstyles.bold20white,
            ),
          ),
        ),
      ],
    );
  }
}
