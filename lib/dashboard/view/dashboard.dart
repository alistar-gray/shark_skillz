import 'package:audioplayers/audioplayers.dart';
import 'package:bottom_bar_matu/bottom_bar_matu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/CustomAlert.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/socketClass.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/view/challenge.dart';
import 'package:sharkSkills/dashboard/view/ocean.dart';
import 'package:sharkSkills/dashboard/view/profile.dart';
import 'package:sharkSkills/dashboard/view/quest.dart';
import 'package:sharkSkills/dashboard/view/wallet.dart';

import '../walkthroughScreen.dart';

class Dashboard extends StatefulWidget {
  Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  DashboardController controller = Get.find();

  @override
  void initState() {
    super.initState();
    // Api.singleton.sp.write("isOceanDialog", false);
    // if (Api.singleton.sp.read("guest") == false &&
    //         Api.singleton.sp.read("isOceanDialog") == null ||
    //     Api.singleton.sp.read("isOceanDialog") == false) {
    //   Future.delayed(Duration(seconds: 2), () {
    //     Api.singleton.sp.write("isOceanDialog", true);
    //     dashboardAlert(context, isOcean: true);
    //   });
    // }
    SocketClass.singleton.connectSocket();
  }

  List<Widget> dashBoardScreens = [
    OceanScreen(),
    Leaderboard(),
    Quest(),
    Wallet(),
    Profile(),
  ];

  List<Widget> walkthroughScreen = [
    Walkthroughscreen("ocean"),
    Walkthroughscreen(
      "challenge",
      title: challengeStringTitle,
      description: challengeStringDescription,
    ),
    Walkthroughscreen(
      "quest",
      title: questStringTitle,
      description: questStringDescription,
    ),
    Walkthroughscreen(
      "wallet",
      title: walletStringTitle,
      description: walletStringDescription,
    ),
    Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        height: Utils.height(context),
        width: Utils.width(context),
        decoration: BoxDecoration(
            image: controller.dashboardIndex.value != 0 &&
                    Api.singleton.sp.read("isOceanDialog") == true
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
                  height: kBottomNavigationBarHeight + 20,
                  selectedIndex: controller.dashboardIndex.value,
                  backgroundColor: DynamicColors.buttonColor,
                  items: [
                    BottomBarItem(
                        svgIcon: SvgPicture.asset(
                            controller.dashboardIndex.value == 0
                                ? "assets/bottom/oceanGold.svg"
                                : "assets/bottom/ocean.svg"),
                        label: 'Ocean',
                        labelTextStyle: skranjiRegular(
                            fontSize: 12,
                            color: controller.dashboardIndex.value == 0
                                ? DynamicColors.buttonSecondaryColor
                                : DynamicColors.whiteColor)),
                    BottomBarItem(
                        svgIcon: SvgPicture.asset(
                            controller.dashboardIndex.value == 1
                                ? "assets/bottom/challengeGold.svg"
                                : "assets/bottom/challenge.svg"),
                        label: 'Challenge',
                        labelTextStyle: skranjiRegular(
                            fontSize: 12,
                            color: controller.dashboardIndex.value == 1
                                ? DynamicColors.buttonSecondaryColor
                                : DynamicColors.whiteColor)),
                    BottomBarItem(
                        svgIcon: SvgPicture.asset(
                            controller.dashboardIndex.value == 2
                                ? "assets/bottom/questGold.svg"
                                : "assets/bottom/quest.svg"),
                        label: 'Quest',
                        labelTextStyle: skranjiRegular(
                            fontSize: 12,
                            color: controller.dashboardIndex.value == 2
                                ? DynamicColors.buttonSecondaryColor
                                : DynamicColors.whiteColor)),
                    BottomBarItem(
                        svgIcon: SvgPicture.asset(
                            controller.dashboardIndex.value == 3
                                ? "assets/bottom/walletGold.svg"
                                : "assets/bottom/wallet.svg"),
                        label: 'Wallet',
                        labelTextStyle: skranjiRegular(
                            fontSize: 12,
                            color: controller.dashboardIndex.value == 3
                                ? DynamicColors.buttonSecondaryColor
                                : DynamicColors.whiteColor)),
                    BottomBarItem(
                        svgIcon: SvgPicture.asset(
                            controller.dashboardIndex.value == 4
                                ? "assets/bottom/profileGold.svg"
                                : "assets/bottom/profile.svg"),
                        label: 'Profile',
                        labelTextStyle: skranjiRegular(
                            fontSize: 12,
                            color: controller.dashboardIndex.value == 4
                                ? DynamicColors.buttonSecondaryColor
                                : DynamicColors.whiteColor)),
                  ],
                  onSelect: ((Api.singleton.sp.read("guest") == false &&
                              Api.singleton.sp.read("fromSignup") == true) &&
                          (Api.singleton.sp.read("isOceanDialog") == null ||
                              Api.singleton.sp.read("isOceanDialog") == false))
                      ? null
                      : (i) async {
                          // if (i == 0) {
                          //   if (Api.singleton.sp.read("guest") == false &&
                          //           Api.singleton.sp.read("isOceanDialog") ==
                          //               null ||
                          //       Api.singleton.sp.read("isOceanDialog") ==
                          //           false) {
                          //     Api.singleton.sp.write("isOceanDialog", true);
                          //     dashboardAlert(context, isOcean: true);
                          //   }
                          // } else if (i == 1) {
                          //   // Api.singleton.sp.write("isChallengeDialog", false);
                          //   if (Api.singleton.sp.read("guest") == false &&
                          //           Api.singleton.sp
                          //                   .read("isChallengeDialog") ==
                          //               null ||
                          //       Api.singleton.sp.read("isChallengeDialog") ==
                          //           false) {
                          //     Api.singleton.sp.write("isChallengeDialog", true);
                          //     welcomeAlert(context, onTap: () {
                          //       Get.back();
                          //     },
                          //         title: challengeStringTitle,
                          //         description: challengeStringDescription,
                          //         buttonText: "Yes",
                          //         isButton: true);
                          //   }
                          // } else if (i == 2) {
                          //   // Api.singleton.sp.write("isQuestDialog", false);
                          //   if (Api.singleton.sp.read("guest") == false &&
                          //           Api.singleton.sp.read("isQuestDialog") ==
                          //               null ||
                          //       Api.singleton.sp.read("isQuestDialog") ==
                          //           false) {
                          //     Api.singleton.sp.write("isQuestDialog", true);
                          //     welcomeAlert(context, onTap: () {
                          //       Get.back();
                          //     },
                          //         backIcon: true,
                          //         title: questStringTitle,
                          //         description: questStringDescription,
                          //         isButton: false);
                          //   }
                          // } else if (i == 3) {
                          //   // Api.singleton.sp.write("isWalletDialog", false);
                          //   if (Api.singleton.sp.read("guest") == false &&
                          //           Api.singleton.sp.read("isWalletDialog") ==
                          //               null ||
                          //       Api.singleton.sp.read("isWalletDialog") ==
                          //           false) {
                          //     Api.singleton.sp.write("isWalletDialog", true);
                          //     welcomeAlert(context, onTap: () {
                          //       Get.back();
                          //     },
                          //         backIcon: true,
                          //         title: walletStringTitle,
                          //         description: walletStringDescription,
                          //         isButton: false);
                          //   }
                          // }

                          if (i != 0) {
                            if (Api.singleton.sp.read("guest") == true) {
                              notAvailableFeature(context, onTap: () {
                                controller.dashboardIndex.value = 0;
                                Get.back();
                              });
                            }
                          }

                          if (i == 3) {
                            if (Api.singleton.sp.read("guest") == false) {
                              controller.getCoinsData();
                              controller.getTransactionHistory();
                            }
                          }
                          controller.dashboardIndex.value = i;

                          // await controller.manageOceanBackgroundSound();
                        },
                ),
              ),
            );
          }),
          body: Obx(() {
            return IndexedStack(
                index: controller.dashboardIndex.value,
                children: ((Api.singleton.sp.read("guest") == false &&
                            Api.singleton.sp.read("fromSignup") == true) &&
                        (Api.singleton.sp.read("isOceanDialog") == null ||
                            Api.singleton.sp.read("isOceanDialog") == false))
                    ? walkthroughScreen
                    : dashBoardScreens
                // [
                //   (Api.singleton.sp.read("guest") == false &&
                //               Api.singleton.sp.read("isOceanDialog") == null ||
                //           Api.singleton.sp.read("isOceanDialog") == false)
                //       ? Walkthroughscreen()
                //       : OceanScreen(),
                //   Leaderboard(),
                //   Quest(),
                //   Wallet(),
                //   Profile(),
                // ],
                );
          }),
        ),
      );
    });
  }
}
