import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/ui/tabs/hadethtab/hadeath_Item.dart';

class HadethTab extends StatelessWidget {
  const HadethTab({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return CarouselSlider(
      options: CarouselOptions(height: height * 0.66, enlargeCenterPage: true),
      items: List.generate(50, (index) => index + 1).map((index) {
        return HadeathItem(index: index);
      }).toList(),
    );
  }
}
