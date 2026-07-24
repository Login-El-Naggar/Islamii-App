import 'package:flutter/material.dart';
import 'package:islami_app/ui/tabs/radioTab/radioDetailsWidget.dart';
import 'package:islami_app/utils/AppAssets.dart';
import 'package:islami_app/utils/AppStyles.dart';
import 'package:islami_app/utils/AppText.dart';

import '../../../utils/AppColors.dart';

class RadioTab extends StatelessWidget {
  const RadioTab({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                color: AppColors.blackbg,
              ),
              child: TabBar(
                dividerColor: Colors.transparent,
                unselectedLabelColor: AppColors.white,
                unselectedLabelStyle: Appstyles.bold16white,
                labelColor: AppColors.black,
                labelStyle: Appstyles.bold16black,
                indicatorColor: AppColors.black,
                indicatorWeight: 2,
                indicator: BoxDecoration(
                  color: AppColors.gold,
                  borderRadius: BorderRadius.circular(40),
                ),
                indicatorSize: TabBarIndicatorSize.tab,

                tabs: [
                  Tab(text: AppText.radio),
                  Tab(text: AppText.reciters),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  ListView(
                    children: [
                      RadioDetailsWidget(
                        Title: AppText.radioIbrahim,
                        bottomDecoration: Appassets.buttonBackground,
                        firsticon: Icons.play_arrow_rounded,
                        secoundicon: Icons.volume_up_rounded,
                      ),
                      RadioDetailsWidget(
                        Title: AppText.radioYassin,
                        bottomDecoration: Appassets.soundWaves,
                        firsticon: Icons.pause_outlined,
                        secoundicon: Icons.volume_off,
                      ),
                      RadioDetailsWidget(
                        Title: AppText.radioAhmed,
                        bottomDecoration: Appassets.buttonBackground,
                        firsticon: Icons.play_arrow_rounded,
                        secoundicon: Icons.volume_up_rounded,
                      ),
                      RadioDetailsWidget(
                        Title: AppText.radioAddokali,
                        bottomDecoration: Appassets.buttonBackground,
                        firsticon: Icons.play_arrow_rounded,
                        secoundicon: Icons.volume_up_rounded,
                      ),
                    ],
                  ),

                  ListView(
                    children: [
                      RadioDetailsWidget(
                        Title: AppText.ibrahim,
                        bottomDecoration: Appassets.buttonBackground,
                        firsticon: Icons.play_arrow_rounded,
                        secoundicon: Icons.volume_up_rounded,
                      ),
                      RadioDetailsWidget(
                        Title: AppText.akram,
                        bottomDecoration: Appassets.soundWaves,
                        firsticon: Icons.pause_outlined,
                        secoundicon: Icons.volume_off,
                      ),
                      RadioDetailsWidget(
                        Title: AppText.majed,
                        bottomDecoration: Appassets.buttonBackground,
                        firsticon: Icons.play_arrow_rounded,
                        secoundicon: Icons.volume_up_rounded,
                      ),
                      RadioDetailsWidget(
                        Title: AppText.malik,
                        bottomDecoration: Appassets.buttonBackground,
                        firsticon: Icons.play_arrow_rounded,
                        secoundicon: Icons.volume_up_rounded,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
