import 'package:flutter/cupertino.dart';

import '../../../utils/AppColors.dart';
import '../../../utils/AppStyles.dart';

class AzkarWidget extends StatelessWidget {
  AzkarWidget({super.key, required this.image, required this.text});

  String image;
  String text;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Container(
      height: height * 0.3,
      width: width * 0.43,
      decoration: BoxDecoration(
        color: AppColors.black,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.gold, width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Image.asset(image),
          Text(text, style: Appstyles.bold16white),
        ],
      ),
    );
  }
}
