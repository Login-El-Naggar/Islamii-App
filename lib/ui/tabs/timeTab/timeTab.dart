import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/utils/AppStyles.dart';

import '../../../model/TimeData.dart';
import '../../../utils/AppAssets.dart';
import '../../../utils/AppColors.dart';
import '../../../utils/AppText.dart';
import 'Azkarwidget.dart';

class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.all(width * 0.03),
      child: SingleChildScrollView(
        child: Column(
          spacing: height * 0.03,
          children: [
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: height * 0.33,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    color: AppColors.brown,
                  ),
                ),
                Image.asset(Appassets.timecontainer),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.07,
                    vertical: height * 0.01,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text("16 july ,", style: Appstyles.bold16white),
                          Text("2024", style: Appstyles.bold16white),
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            AppText.prayTime,
                            style: Appstyles.bold20gradbrown,
                          ),
                          Text("Tuesday", style: Appstyles.bold20black),
                        ],
                      ),
                      Column(
                        children: [
                          Text("09 Muh ,", style: Appstyles.bold16white),
                          Text("1989", style: Appstyles.bold16white),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: height * 0.1),
                  child: CarouselSlider.builder(
                    itemCount: 7,
                    itemBuilder:
                        (
                          BuildContext context,
                          int itemIndex,
                          int pageViewIndex,
                        ) => Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                AppColors.black,
                                AppColors.gradientBrown,
                                AppColors.gradientGold,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Center(
                                child: Text(
                                  TimeData.SalaName[itemIndex],
                                  style: Appstyles.bold16white,
                                ),
                              ),

                              Center(
                                child: Text(
                                  TimeData.SalaDate[itemIndex],
                                  style: Appstyles.bold32white,
                                ),
                              ),

                              Center(
                                child: Text(
                                  TimeData.Date[itemIndex],
                                  style: Appstyles.bold16white,
                                ),
                              ),
                            ],
                          ),
                        ),
                    options: CarouselOptions(
                      height: height * 0.18,
                      viewportFraction: 0.28,
                      enlargeCenterPage: true,
                      enlargeFactor: 0.25,
                    ),
                  ),
                ),
                Positioned(
                  bottom: height * 0.03,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.08),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(width: 24),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "Next Pray",
                                style: Appstyles.bold16gradbrown,
                              ),
                              TextSpan(
                                text: "-02:32",
                                style: Appstyles.bold16black,
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.volume_off,
                          color: AppColors.black,
                          size: 28,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Text("Azkar", style: Appstyles.bold16white),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                AzkarWidget(
                  image: Appassets.eveningAzkar,
                  text: "Evening Azkar",
                ),
                AzkarWidget(
                  image: Appassets.morningAzkar,
                  text: "Morning Azkar",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
