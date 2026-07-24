import 'package:flutter/material.dart';

import '../../../utils/AppColors.dart';
import '../../../utils/AppStyles.dart';

class RadioDetailsWidget extends StatelessWidget {
  RadioDetailsWidget({
    super.key,
    required this.Title,
    required this.bottomDecoration,
    required this.firsticon,
    required this.secoundicon,
  });

  String Title;
  String bottomDecoration;
  IconData firsticon;
  IconData secoundicon;

  @override
  Widget build(BuildContext context) {
    var heigth = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      margin: EdgeInsets.symmetric(vertical: heigth * 0.01),
      height: heigth * 0.21,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.gold,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: EdgeInsets.all(heigth * 0.02),
            child: Text(Title, style: Appstyles.bold20black),
          ),
          Stack(
            children: [
              Image.asset(bottomDecoration, color: AppColors.blackbg),
              Positioned(
                bottom: 0,
                left: width * 0.1,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(firsticon, color: AppColors.black, size: 50),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(secoundicon, color: AppColors.black, size: 40),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
