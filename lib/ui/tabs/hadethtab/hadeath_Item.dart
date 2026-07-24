import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/model/hadeth.dart';
import 'package:islami_app/utils/AppAssets.dart';
import 'package:islami_app/utils/AppColors.dart';
import 'package:islami_app/utils/AppRouts.dart';
import 'package:islami_app/utils/AppStyles.dart';

class HadeathItem extends StatefulWidget {
  HadeathItem({super.key, required this.index});

  int index;

  @override
  State<HadeathItem> createState() => _HadeathItemState();
}

class _HadeathItemState extends State<HadeathItem> {
  Hadeth? hadeth;

  void initState() {
    super.initState();
    loadfile();
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRouts.hadeathDetailsScreen,
          arguments: {
            'index': widget.index,
            'title': hadeth?.title,
            'content': hadeth?.content,
          },
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.gold,
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(Appassets.hadeathBackground),
          ),
        ),
        margin: EdgeInsetsGeometry.symmetric(horizontal: width * 0.01),
        child: hadeth == null
            ? Center(child: CircularProgressIndicator())
            : Column(
                spacing: height * 0.01,
                children: [
                  Padding(
                    padding: EdgeInsets.all(width * 0.02),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          Appassets.leftDecoration,
                          color: AppColors.black,
                          width: width * 0.16,
                        ),

                        Expanded(
                          child: Text(
                            hadeth?.title ?? '',
                            style: Appstyles.bold24black,
                            textAlign: TextAlign.center,
                          ),
                        ),

                        Image.asset(
                          Appassets.rightDecoration,
                          color: AppColors.black,
                          width: width * 0.16,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsetsGeometry.only(
                        left: width * 0.05,
                        right: width * 0.05,
                      ),
                      child: Text(
                        hadeth?.content ?? '',
                        style: Appstyles.bold16black.copyWith(
                          height: height * 0.003,
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Image.asset(
                      Appassets.buttonBackground,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  void loadfile() async {
    String file = await rootBundle.loadString(
      "assets/files/hadeath/h${widget.index}.txt",
    );
    String title = file.substring(0, file.indexOf("\n"));
    String content = file.substring(file.indexOf("\n") + 1);
    hadeth = Hadeth(title: title, content: content);
    setState(() {});
  }
}
