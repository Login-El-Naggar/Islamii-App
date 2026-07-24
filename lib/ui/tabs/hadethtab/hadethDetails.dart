import 'package:flutter/cupertino.dart';

import '../../../model/hadeth.dart';
import '../../../utils/AppRouts.dart';
import '../quranTab/ReusabaleWidget.dart';

class HadethDetails extends StatelessWidget {
  HadethDetails({super.key});

  Hadeth? hadeth;

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    int index = args['index'];
    String title = args['title'];
    String content = args['content'];
    return RusableWidget(
      index: index,
      englishTitle: "hadeth${index}",
      arabicTitle: title,
      showIcon: false,
      routePage: AppRouts.hadeathScreen,
      showNumber: false,
      content: content,
    );
  }
}
