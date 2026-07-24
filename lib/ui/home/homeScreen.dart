import 'package:flutter/material.dart';
import 'package:islami_app/ui/tabs/quranTab/quranTab.dart';
import 'package:islami_app/utils/AppAssets.dart';
import 'package:islami_app/utils/AppColors.dart';

import '../tabs/hadethtab/hadethTab.dart';
import '../tabs/radioTab/radio-tab.dart';
import '../tabs/sebhaTab/sebhaTab.dart';
import '../tabs/timeTab/timeTab.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Widget> tabs = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  List<String> backGroundImages = [
    Appassets.quranBackGround,
    Appassets.hadethBackGround,
    Appassets.sebhaBackGround,
    Appassets.radioBackGround,
    Appassets.timeBackGround,
  ];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            backGroundImages[selectedIndex],
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.fill,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(Appassets.backGroundLogo, height: height * 0.2),
              Expanded(child: tabs[selectedIndex]),
            ],
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          selectedIndex = index;
          setState(() {});
        },
        items: [
          bottomNavigationBar(
            icon: Appassets.quranIcon,
            label: "Quran",
            index: 0,
          ),
          bottomNavigationBar(
            icon: Appassets.hadethIcon,
            label: "Hadeth",
            index: 1,
          ),
          bottomNavigationBar(
            icon: Appassets.sebhaIcon,
            label: "Sebha",
            index: 2,
          ),
          bottomNavigationBar(
            icon: Appassets.radioIcon,
            label: "radio",
            index: 3,
          ),
          bottomNavigationBar(
            icon: Appassets.timeIcon,
            label: "time",
            index: 4,
          ),
        ],
      ),
    );
  }

  BottomNavigationBarItem bottomNavigationBar({
    required String icon,
    required String label,
    required int index,
  }) {
    return BottomNavigationBarItem(
      icon: selectedIndex == index
          ? Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.blackbg,
                borderRadius: BorderRadius.circular(66),
              ),
              child: ImageIcon(AssetImage(icon)),
            )
          : ImageIcon(AssetImage(icon)),
      label: label,
    );
  }
}
