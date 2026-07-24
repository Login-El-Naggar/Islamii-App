import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../utils/AppAssets.dart';
import '../../../utils/AppColors.dart';
import '../../../utils/AppStyles.dart';

class RusableWidget extends StatefulWidget {
  RusableWidget({
    super.key,
    required this.index,
    required this.englishTitle,
    required this.arabicTitle,
    required this.routePage,
    this.fileName,
    this.content,
    this.showNumber = true,
    this.showIcon = true,
  });

  int index;
  String englishTitle;
  String arabicTitle;
  String routePage;
  String? fileName;
  String? content;
  bool showNumber;
  bool showIcon;

  @override
  State<RusableWidget> createState() => _RusableWidgetState();
}

class _RusableWidgetState extends State<RusableWidget> {
  List<String> files = [];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    if (files.isEmpty && widget.content == null) {
      loadSuraDetails();
    }
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(widget.englishTitle, style: Appstyles.bold24gold),
            widget.showIcon
                ? IconButton(
                    onPressed: () {
                      Navigator.of(context).pop(widget.routePage);
                    },
                    icon: Icon(Icons.change_circle),
                  )
                : const SizedBox(),
          ],
        ),
        iconTheme: IconThemeData(color: AppColors.gold),
      ),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Align(
                alignment: AlignmentGeometry.topLeft,
                child: Image.asset(Appassets.leftDecoration),
              ),
              Align(
                alignment: AlignmentGeometry.topCenter,
                child: Text(widget.arabicTitle, style: Appstyles.bold24gold),
              ),

              Align(
                alignment: AlignmentGeometry.topRight,
                child: Image.asset(Appassets.rightDecoration),
              ),
            ],
          ),
          Expanded(
            child: (widget.content == null && files.isEmpty)
                ? Center(
                    child: CircularProgressIndicator(color: AppColors.gold),
                  )
                : SingleChildScrollView(
                    child: Text(
                      widget.content ??
                          (widget.showNumber
                              ? List.generate(
                                  files.length,
                                  (index) => "${files[index]} [${index + 1}] ",
                                ).join(" ")
                              : files.join(" ")),
                      style: Appstyles.bold20gold.copyWith(height: 2),
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                    ),
                  ),
          ),

          Image.asset(Appassets.buttonBackground),
        ],
      ),
    );
  }

  void loadSuraDetails() async {
    String file = await rootBundle.loadString("${widget.fileName}");
    List<String> lines = file.split("\n");
    files = lines;
    setState(() {});
  }
}
