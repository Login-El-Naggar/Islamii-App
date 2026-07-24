import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/model/QuranResources.dart';
import 'package:islami_app/ui/tabs/quranTab/ReusabaleWidget.dart';

import '../../../utils/AppRouts.dart';

class SuraDetails2 extends StatelessWidget {
  const SuraDetails2({super.key});

  @override
  Widget build(BuildContext context) {
    int index = ModalRoute.of(context)?.settings.arguments as int;
    return RusableWidget(
      index: index,
      englishTitle: QuranResources.englishQuranSuraName[index],
      arabicTitle: QuranResources.arabicQuranSuraName[index],
      routePage: AppRouts.quranTabScreen,
      fileName: "assets/files/quran/${index + 1}.txt",
    );
  }
}
