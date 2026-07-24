import 'package:flutter/material.dart';
import 'package:islami_app/utils/AppAssets.dart';

import '../../../model/sebhaResources.dart';
import '../../../utils/AppStyles.dart';
import '../../../utils/AppText.dart';

class SebhaTab extends StatefulWidget {
  SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  double turns = 0;
  int count = 0;
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text(AppText.sebhatxt, style: Appstyles.bold36white),
          Image.asset(Appassets.sebhaheader),
          Stack(
            alignment: Alignment.center,
            children: [
              InkWell(
                onTap: () {
                  setState(() {
                    turns += 0.03;
                    count++;
                    if (count == 32) {
                      count = 0;
                      index++;

                      if (index == SebhaResources.tsbeeh.length) {
                        index = 0;
                      }
                    }
                  });
                },
                child: AnimatedRotation(
                  turns: turns,
                  duration: Duration(milliseconds: 300),
                  child: Image.asset(Appassets.sebhabody),
                ),
              ),
              Column(
                spacing: 50,
                children: [
                  Text(
                    SebhaResources.tsbeeh[index],
                    style: Appstyles.bold36white,
                  ),
                  Text(count.toString(), style: Appstyles.bold36white),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
