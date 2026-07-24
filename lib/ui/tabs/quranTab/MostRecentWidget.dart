import 'package:flutter/cupertino.dart';
import 'package:islami_app/model/QuranResources.dart';
import 'package:provider/provider.dart';

import '../../../providers/mostRecentProvider.dart';
import '../../../utils/AppAssets.dart';
import '../../../utils/AppColors.dart';
import '../../../utils/AppStyles.dart';

class MostRecentWidget extends StatefulWidget {
  MostRecentWidget({super.key});

  @override
  State<MostRecentWidget> createState() => _MostRecentWidgetState();
}

class _MostRecentWidgetState extends State<MostRecentWidget> {
  late MostRecentProvider mostRecentProvider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      mostRecentProvider.readMostRecent();
    });
  }

  @override
  Widget build(BuildContext context) {
    mostRecentProvider = Provider.of<MostRecentProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Visibility(
      visible: mostRecentProvider.mostRecentList.isNotEmpty,
      child: Column(
        spacing: height * 0.02,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Most Recently", style: Appstyles.bold16white),
          SizedBox(
            height: height * 0.22,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => Container(
                padding: EdgeInsets.all(width * 0.03),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColors.gold,
                ),
                child: Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          QuranResources.englishQuranSuraName[mostRecentProvider
                              .mostRecentList[index]],
                          style: Appstyles.bold24black,
                        ),
                        Text(
                          QuranResources.arabicQuranSuraName[mostRecentProvider
                              .mostRecentList[index]],
                          style: Appstyles.bold24black,
                        ),
                        Text(
                          "${QuranResources.AyaNumber[mostRecentProvider.mostRecentList[index]]} Verses",
                          style: Appstyles.bold14black,
                        ),
                      ],
                    ),
                    Image.asset(Appassets.mostRecent),
                  ],
                ),
              ),
              separatorBuilder: (context, index) =>
                  SizedBox(width: width * 0.04),
              itemCount: mostRecentProvider.mostRecentList.length,
            ),
          ),
        ],
      ),
    );
  }
}
