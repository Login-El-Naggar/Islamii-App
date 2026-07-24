import 'package:flutter/material.dart';
import 'package:islami_app/model/QuranResources.dart';
import 'package:islami_app/ui/tabs/quranTab/surawidget.dart';
import 'package:islami_app/utils/AppAssets.dart';
import 'package:islami_app/utils/AppRouts.dart';

import '../../../cahce/sharedPrefrence.dart';
import '../../../utils/AppColors.dart';
import '../../../utils/AppStyles.dart';
import 'MostRecentWidget.dart';

class QuranTab extends StatefulWidget {
  QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<int> filteredList = List.generate(114, (index) => index);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.all(width * 0.03),
      child: SingleChildScrollView(
        child: Column(
          spacing: height * 0.02,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              cursorColor: AppColors.gold,
              onChanged: (text) {
                searchbySuraName(text);
              },
              style: TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                prefixIcon: Image.asset(Appassets.searchIcon),
                hintText: "Sura Name",
                hintStyle: Appstyles.bold16white,
                enabledBorder: outlineInputBorder(),
                focusedBorder: outlineInputBorder(),
              ),
            ),
            MostRecentWidget(),
            Text("Suras List", style: Appstyles.bold16white),
            filteredList.isEmpty
                ? Center(
                    child: Text(
                      "No Sura Name is Found",
                      style: Appstyles.bold24gold,
                    ),
                  )
                : ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) => InkWell(
                      onTap: () {
                        saveData(filteredList[index]);
                        Navigator.of(context).pushNamed(
                          AppRouts.suraDetailsScreen,
                          arguments: filteredList[index],
                        );
                      },
                      child: SuraWidget(index: filteredList[index]),
                    ),
                    separatorBuilder: (context, index) {
                      return Divider(
                        color: AppColors.white,
                        indent: width * 0.06,
                        endIndent: width * 0.06,
                        height: height * 0.03,
                      );
                    },
                    itemCount: filteredList.length,
                  ),
          ],
        ),
      ),
    );
  }

  OutlineInputBorder outlineInputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: AppColors.gold),
    );
  }

  void searchbySuraName(String text) {
    List<int> searchList = [];
    for (int i = 0; i < QuranResources.englishQuranSuraName.length; i++) {
      if (QuranResources.englishQuranSuraName[i].toLowerCase().contains(
        text.toLowerCase(),
      )) {
        searchList.add(i);
      }

      if (QuranResources.arabicQuranSuraName[i].toLowerCase().contains(
        text.toLowerCase(),
      )) {
        searchList.add(i);
      }
    }
    filteredList = searchList;
    setState(() {});
  }
}
