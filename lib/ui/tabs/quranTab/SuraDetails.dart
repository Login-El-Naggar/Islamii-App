import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/model/QuranResources.dart';
import 'package:islami_app/ui/tabs/quranTab/suraItems.dart';
import 'package:islami_app/utils/AppAssets.dart';
import 'package:islami_app/utils/AppColors.dart';
import 'package:islami_app/utils/AppStyles.dart';
import 'package:provider/provider.dart';

import '../../../providers/mostRecentProvider.dart';
import '../../../utils/AppRouts.dart';

class SuraDetails extends StatefulWidget {
  SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  List<String> ayanQuran = [];
  late MostRecentProvider mostRecentProvider;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    mostRecentProvider = Provider.of<MostRecentProvider>(context);
    int index = ModalRoute.of(context)?.settings.arguments as int;
    if (ayanQuran.isEmpty) {
      loadSuraDetails(index);
    }
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        //centerTitle: true,
        backgroundColor: AppColors.black,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              QuranResources.englishQuranSuraName[index],
              style: Appstyles.bold24gold,
            ),
            IconButton(
              onPressed: () {
                Navigator.of(
                  context,
                ).pushNamed(AppRouts.suraDetailsScreen2, arguments: index);
              },
              icon: Icon(Icons.change_circle),
            ),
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
                child: Text(
                  QuranResources.arabicQuranSuraName[index],
                  style: Appstyles.bold20gold,
                ),
              ),

              Align(
                alignment: AlignmentGeometry.topRight,
                child: Image.asset(Appassets.rightDecoration),
              ),
            ],
          ),
          Expanded(
            child: ayanQuran.isEmpty
                ? Center(
                    child: CircularProgressIndicator(color: AppColors.gold),
                  )
                : ListView.separated(
                    itemBuilder: (context, index) =>
                        SuraItems(text: ayanQuran[index], index: index),
                    separatorBuilder: (context, index) => SizedBox(),
                    itemCount: ayanQuran.length,
                  ),
          ),

          Image.asset(Appassets.buttonBackground),
        ],
      ),
    );
  }

  void loadSuraDetails(int index) async {
    String file = await rootBundle.loadString(
      "assets/files/quran/${index + 1}.txt",
    );
    List<String> lines = file.split("\n");

    ayanQuran = lines;
    setState(() {});
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    mostRecentProvider.readMostRecent();
  }
}
