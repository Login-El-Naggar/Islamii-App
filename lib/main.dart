import 'package:flutter/material.dart';
import 'package:islami_app/providers/mostRecentProvider.dart';
import 'package:islami_app/ui/home/homeScreen.dart';
import 'package:islami_app/ui/home/introductionScreen.dart';
import 'package:islami_app/ui/tabs/hadethtab/hadethDetails.dart';
import 'package:islami_app/ui/tabs/hadethtab/hadethTab.dart';
import 'package:islami_app/ui/tabs/quranTab/SuraDetails.dart';
import 'package:islami_app/ui/tabs/quranTab/SuraDetails2.dart';
import 'package:islami_app/ui/tabs/quranTab/quranTab.dart';
import 'package:islami_app/ui/tabs/sebhaTab/sebhaTab.dart';
import 'package:islami_app/utils/AppRouts.dart';
import 'package:islami_app/utils/AppTheme.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => MostRecentProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      darkTheme: Apptheme.darkTheme,
      themeMode: ThemeMode.dark,
      initialRoute: AppRouts.introductionScreenName,
      routes: {
        AppRouts.homeRoutName: (context) => HomeScreen(),
        AppRouts.introductionScreenName: (context) => OnBoardingPage(),
        AppRouts.suraDetailsScreen: (context) => SuraDetails(),
        AppRouts.suraDetailsScreen2: (context) => SuraDetails2(),
        AppRouts.hadeathScreen: (context) => HadethTab(),
        AppRouts.hadeathDetailsScreen: (context) => HadethDetails(),
        AppRouts.sebhaScreen: (context) => SebhaTab(),
        AppRouts.quranTabScreen: (context) => QuranTab(),
      },
    );
  }
}
