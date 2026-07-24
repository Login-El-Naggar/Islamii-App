import 'package:flutter/cupertino.dart';
import 'package:islami_app/utils/AppColors.dart';
import 'package:islami_app/utils/AppStyles.dart';

class SuraItems extends StatelessWidget {
  String text;
  int index;

  SuraItems({super.key, required this.text, required this.index});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Container(
      margin: EdgeInsets.all(height * 0.01),
      padding: EdgeInsets.all(height * 0.02),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gold, width: 2),
      ),
      child: Text(" [ ${index + 1} ] ${text} ", style: Appstyles.bold20gold),
    );
  }
}
