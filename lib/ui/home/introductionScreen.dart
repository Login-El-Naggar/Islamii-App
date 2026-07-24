import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/utils/AppColors.dart';

import '../../utils/AppAssets.dart';
import 'homeScreen.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  OnBoardingPageState createState() => OnBoardingPageState();
}

class OnBoardingPageState extends State<OnBoardingPage> {
  final introKey = GlobalKey<IntroductionScreenState>();

  void _onIntroEnd(BuildContext context) {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => HomeScreen()));
  }

  Widget _buildImage(String assetName, [double height = 350]) {
    return Image.asset('assets/$assetName', height: height);
  }

  @override
  Widget build(BuildContext context) {
    const bodyStyle = TextStyle(fontSize: 19.0);
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    const pageDecoration = PageDecoration(
      titleTextStyle: TextStyle(fontSize: 28.0, fontWeight: FontWeight.w700),
      bodyTextStyle: bodyStyle,
      bodyPadding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
      pageColor: AppColors.white,
      imagePadding: EdgeInsets.zero,
    );

    return IntroductionScreen(
      key: introKey,
      globalBackgroundColor: AppColors.black,
      allowImplicitScrolling: true,
      //autoScrollDuration: 3000,
      infiniteAutoScroll: false,
      globalHeader: Padding(
        padding: const EdgeInsets.only(top: 26),
        child: _buildImage('images/islami_img.png', 125),
      ),

      //globalFooter: SizedBox(width: double.infinity, height: 60),
      pages: [
        PageViewModel(
          titleWidget: Padding(
            padding: const EdgeInsets.only(top: 150),
            child: _buildImage(Appassets.introductionScreen1),
          ),
          bodyWidget: Text(
            "Welcome To Islami App.",
            style: TextStyle(
              color: AppColors.gold,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),

        PageViewModel(
          titleWidget: Padding(
            padding: const EdgeInsets.only(top: 125),
            child: _buildImage(Appassets.introductionScreen2),
          ),
          bodyWidget: Text(
            "Welcome To Islami \n\n We Are Very Exited To Have You In Our Community",
            style: TextStyle(
              color: AppColors.gold,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        PageViewModel(
          titleWidget: Padding(
            padding: const EdgeInsets.only(top: 125),
            child: _buildImage(Appassets.introductionScreen3),
          ),
          bodyWidget: Text(
            "Reading The Quran  \n\n Read, and your Lord is the Most Generous",
            style: TextStyle(
              color: AppColors.gold,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        PageViewModel(
          titleWidget: Padding(
            padding: const EdgeInsets.only(top: 125),
            child: _buildImage(Appassets.introductionScreen4),
          ),
          bodyWidget: Text(
            "Bearish \n\n Praise the name of your Lord, the Most High",
            style: TextStyle(
              color: AppColors.gold,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),

        PageViewModel(
          titleWidget: Padding(
            padding: const EdgeInsets.only(top: 125),
            child: _buildImage(Appassets.introductionScreen5),
          ),
          bodyWidget: Text(
            "Holy Quran Radio\n\n You can listen to the Holy Quran Radio through the application for free and easily",
            style: TextStyle(
              color: AppColors.gold,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
      onDone: () => _onIntroEnd(context),
      showSkipButton: false,
      skipOrBackFlex: 0,
      nextFlex: 0,
      showBackButton: true,
      //rtl: true, // Display as right-to-left
      back: const Text(
        "Back",
        style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.gold),
      ),
      next: const Text(
        "Next",
        style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.gold),
      ),
      done: const Text(
        'Finish',
        style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.gold),
      ),
      curve: Curves.fastLinearToSlowEaseIn,
      controlsMargin: const EdgeInsets.all(16),
      controlsPadding: kIsWeb
          ? const EdgeInsets.all(12.0)
          : const EdgeInsets.fromLTRB(8.0, 4.0, 8.0, 4.0),
      dotsDecorator: const DotsDecorator(
        size: Size(10.0, 10.0),
        color: AppColors.gray,
        activeColor: AppColors.gold,
        activeSize: Size(22.0, 10.0),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0)),
        ),
      ),
      dotsContainerDecorator: const ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        ),
      ),
    );
  }
}
