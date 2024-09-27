import 'package:bottom_bar_matu/bottom_bar_matu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/CustomAlert.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/view/challenge.dart';
import 'package:sharkSkills/dashboard/view/ocean.dart';
import 'package:sharkSkills/dashboard/view/profile.dart';
import 'package:sharkSkills/dashboard/view/quest.dart';
import 'package:sharkSkills/dashboard/view/wallet.dart';

class Dashboard extends StatelessWidget {
  Dashboard({super.key});

  DashboardController controller = Get.find();
  RxInt index = 0.obs;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
      height: Utils.height(context),
      width: Utils.width(context),
      decoration: BoxDecoration(
          image: index.value != 0
              ? null
              : DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage("assets/gifs/background.gif"))),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          bottomNavigationBar: Obx(() {
            return Container(
              color: DynamicColors.buttonColor,
              child: SafeArea(
                child: BottomBarBubble(
                  height: kBottomNavigationBarHeight+20,
                  selectedIndex: index.value,
                  backgroundColor: DynamicColors.buttonColor,
                  items: [
                    BottomBarItem(
                        svgIcon: SvgPicture.asset(index.value == 0
                            ? "assets/bottom/oceanGold.svg"
                            : "assets/bottom/ocean.svg"),
                        label: 'Ocean',
                        labelTextStyle: skranjiRegular(
                            fontSize: 12,
                            color: index.value == 0
                                ? DynamicColors.buttonSecondaryColor
                                : DynamicColors.whiteColor)),
                    BottomBarItem(
                        svgIcon: SvgPicture.asset(index.value == 1
                            ? "assets/bottom/challengeGold.svg"
                            : "assets/bottom/challenge.svg"),
                        label: 'Challenge',
                        labelTextStyle: skranjiRegular(
                            fontSize: 12,
                            color: index.value == 1
                                ? DynamicColors.buttonSecondaryColor
                                : DynamicColors.whiteColor)),
                    BottomBarItem(
                        svgIcon: SvgPicture.asset(index.value == 2
                            ? "assets/bottom/questGold.svg"
                            : "assets/bottom/quest.svg"),
                        label: 'Quest',
                        labelTextStyle: skranjiRegular(
                            fontSize: 12,
                            color: index.value == 2
                                ? DynamicColors.buttonSecondaryColor
                                : DynamicColors.whiteColor)),
                    BottomBarItem(
                        svgIcon: SvgPicture.asset(index.value == 3
                            ? "assets/bottom/walletGold.svg"
                            : "assets/bottom/wallet.svg"),
                        label: 'Wallet',
                        labelTextStyle: skranjiRegular(
                            fontSize: 12,
                            color: index.value == 3
                                ? DynamicColors.buttonSecondaryColor
                                : DynamicColors.whiteColor)),
                    BottomBarItem(
                        svgIcon: SvgPicture.asset(index.value == 4
                            ? "assets/bottom/profileGold.svg"
                            : "assets/bottom/profile.svg"),
                        label: 'Profile',

                        labelTextStyle: skranjiRegular(
                            fontSize: 12,
                            color: index.value == 4
                                ? DynamicColors.buttonSecondaryColor
                                : DynamicColors.whiteColor)),
                  ],

                  onSelect: (i) {
                    if (i != 0) {
                      if (Api.singleton.sp.read("guest") == true) {
                        notAvailableFeature(context, onTap: () {
                          index.value = 0;
                          Get.back();
                        });
                      }
                    }
                    if(i == 3){
                      controller.getCoinsData();
                      controller.getTransactionHistory();

                    }
                      index.value = i;

                  },
                ),
              ),
            );
          }),
          body: Obx(() {
            return IndexedStack(
              index: index.value,
              children: [
                OceanScreen(),
                Leaderboard(),
                Quest(),
                Wallet(),
                Profile(),
              ],
            );
          }),
        ),
      );
    });
  }
}
