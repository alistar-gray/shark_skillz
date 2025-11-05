import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/CustomAlert.dart';
import 'package:sharkSkills/Components/Dummy.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/customWidget.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/model/badgesModel.dart';
import 'package:sharkSkills/dashboard/model/oceansModel.dart';
import 'package:sharkSkills/dashboard/view/dashboard.dart';
import 'package:sharkSkills/intro/iconsModel.dart';
import 'package:sharkSkills/singletonUser.dart';

import '../../Components/Network/API.dart';
import '../../Credentials/controller/credentialController.dart';

class Profile extends StatefulWidget {
  Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  DashboardController controller = Get.find();

  @override
  void initState() {
    // makeStateChange();
    super.initState();
  }

  Future<void> makeStateChange() async {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(Duration(seconds: 3));
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.secondaryColor.withOpacity(0.8),
      appBar: AppBar(
        elevation: 5,
        backgroundColor: DynamicColors.secondaryColor,
        automaticallyImplyLeading: false,
        title: Text(
          "Profile",
          style: skranjiRegular(color: DynamicColors.whiteColor),
        ),
        centerTitle: true,
        leading:
            //  Align(
            //         alignment: Alignment.centerLeft,
            //         child:
            Padding(
          padding: const EdgeInsets.only(left: 10, top: 10),
          child: GestureDetector(
              onTap: () {
                alertButtonMethod(context,
                    titleText: "Would you like to review the functional guide?",
                    theme: Colors.black,
                    childrenData: [
                      SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            CustomContainer(
                              color: DynamicColors.accentColor,
                              buttonSecondaryColor: DynamicColors.accentColor,
                              buttonPrimaryColor: DynamicColors.accentColor,
                              onTap: () {
                                Get.back();
                              },
                              padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 30),
                              borderColor: Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              child: Text(
                                "Back",
                                style: skranjiBold(
                                    color: DynamicColors.black, fontSize: 15),
                              ),
                            ),
                            Spacer(),
                            CustomButton(
                              text: "Yes",
                              isLong: true,
                              onTap: () {
                                Api.singleton.sp.write("isOceanDialog", false);
                                Api.singleton.sp
                                    .write("isChallengeDialog", false);
                                Api.singleton.sp.write("isQuestDialog", false);
                                Api.singleton.sp.write("isWalletDialog", false);
                                Api.singleton.sp.write("fromSignup", true);

                                Get.back();

                                controller.dashboardIndex.value = 0;
                              },
                              padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 30),
                              borderColor: Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              style: skranjiBold(
                                  color: DynamicColors.buttonSecondaryColor,
                                  fontSize: 15),
                            ),
                          ],
                        ),
                      ),
                    ]);
                // Get.toNamed(Routes.guideClass);
              },
              child: SizedBox(
                height: 0,
                width: 0,
                child: svg.SvgPicture.asset(
                  "assets/book.svg",
                  width: 0,
                ),
              )),
          // )
        ),
        actions: [
          GestureDetector(
              onTap: () {
                Get.toNamed(Routes.editProfile);
              },
              child: svg.SvgPicture.asset("assets/profileEdit.svg")),
          SizedBox(
            width: 10,
          ),
          GestureDetector(
              onTap: () {
                alertButtonMethod(context,
                    titleText: "Do you really want to Logout",
                    theme: Colors.black,
                    childrenData: [
                      SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            CustomContainer(
                              color: DynamicColors.accentColor,
                              buttonSecondaryColor: DynamicColors.accentColor,
                              buttonPrimaryColor: DynamicColors.accentColor,
                              onTap: () {
                                Get.back();
                              },
                              padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 30),
                              borderColor: Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              child: Text(
                                "Back",
                                style: skranjiBold(
                                    color: DynamicColors.black, fontSize: 15),
                              ),
                            ),
                            Spacer(),
                            CustomButton(
                              text: "Logout",
                              isLong: true,
                              onTap: () async {
                                controller.logout();
                              },
                              padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 20),
                              borderColor: Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              style: skranjiBold(
                                  color: DynamicColors.buttonSecondaryColor,
                                  fontSize: 15),
                            ),
                          ],
                        ),
                      ),
                    ]);
              },
              child: svg.SvgPicture.asset("assets/logout.svg")),
          SizedBox(
            width: 10,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(Utils.height(context) / 4),
          child: GetBuilder<DashboardController>(builder: (controller) {
            if (controller.userDetails == null) {
              return Container();
            }

            return Column(
              children: [
                SizedBox(
                  height: 30,
                ),
                Stack(
                  alignment: Alignment(1, 1),
                  children: [
                    Center(
                      child: Container(
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: DynamicColors.buttonColor, width: 2)),
                        child: Padding(
                          padding: const EdgeInsets.all(3),
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: CachedNetworkImageProvider(controller
                                            .userDetails!.profilePicture ??
                                        dummyProfile))),
                          ),
                        ),
                      ),
                    ),
                    // Align(
                    //     alignment: Alignment(0.18,1),
                    //     child: svg.SvgPicture.asset("assets/editIcon.svg"))
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  controller.userDetails!.name ?? "",
                  style: skranjiRegular(),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  controller.userDetails!.email ?? "",
                  style: skranjiRegular(fontSize: 16),
                ),
                SizedBox(
                  height: 10,
                ),
              ],
            );
          }),
        ),
      ),
      body: SingleChildScrollView(
        child: GetBuilder<DashboardController>(builder: (controller) {
          return controller.userDetails == null
              ? SizedBox.shrink()
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Achievement",
                          style: skranjiRegular(fontSize: 16),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      if (controller.userDetails != null)
                        SizedBox(
                          width: Utils.width(context),
                          height: Utils.height(context) / 4.5,
                          child: Row(
                            children: [
                              Expanded(
                                  child: streakWidget(
                                      context,
                                      "assets/achievement/ach2.svg",
                                      controller.userDetails!.totalCoins
                                          .toString(),
                                      "Coins")),
                              Expanded(
                                  child: streakWidget(
                                      context,
                                      "assets/achievement/fireAch.svg",
                                      controller.userDetails!.dailyStreakCount
                                          .toString(),
                                      "Daily Streak")),
                            ],
                          ),
                        ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          Text(
                            "Badges",
                            style: skranjiRegular(fontSize: 16),
                          ),
                          Spacer(),
                          GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: () {
                              Get.toNamed(Routes.userBadges);
                            },
                            child: Text(
                              "View all",
                              style: skranjiRegular(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      SizedBox(
                        width: Utils.width(context),
                        height: Utils.height(context) / 4.5,
                        child: controller.badgesModel == null
                            ? SizedBox.shrink()
                            : NotificationListener<ScrollNotification>(
                                onNotification: (scroll) {
                                  if (scroll.metrics.pixels ==
                                      scroll.metrics.maxScrollExtent) {
                                    print("max");
                                    if (controller.wait == false) {
                                      controller.wait = true;
                                      if (controller
                                              .badgesModel!.data!.nextPageUrl !=
                                          null) {
                                        controller.getBadges(
                                            fullUrl: controller.badgesModel!
                                                .data!.nextPageUrl);
                                        return true;
                                      } else {
                                        print("next Url Null");
                                      }
                                    }
                                    return false;
                                  } else {
                                    print("min");
                                  }
                                  return false;
                                },
                                child: ListView.builder(
                                    shrinkWrap: true,
                                    padding: EdgeInsets.zero,
                                    scrollDirection: Axis.horizontal,
                                    itemCount: controller
                                        .badgesModel!.data!.data!.length,
                                    itemBuilder: (context, index) {
                                      BadgesData data = controller
                                          .badgesModel!.data!.data![index];
                                      return Padding(
                                        padding:
                                            const EdgeInsets.only(right: 10),
                                        child: CustomContainer(
                                          onTap: () {
                                            if (data.userBadge == null) {
                                              Get.toNamed(
                                                  Routes.achievementProgress,
                                                  arguments: {
                                                    "id": data.id!,
                                                  });
                                            }
                                          },
                                          width: Utils.width(context) / 2.5,
                                          color: data.userBadge == null
                                              ? Colors.grey
                                              : Colors.white,
                                          buttonSecondaryColor:
                                              DynamicColors.buttonColor,
                                          buttonPrimaryColor:
                                              DynamicColors.buttonColor,
                                          child: Column(
                                            children: [
                                              SizedBox(
                                                height: 20,
                                              ),
                                              data.userBadge == null
                                                  ? CachedNetworkImage(
                                                      imageUrl:
                                                          data.avatarLock!,
                                                      height: 70,
                                                    )
                                                  : CachedNetworkImage(
                                                      imageUrl: data.avatar!,
                                                      height: 50,
                                                    ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Spacer(),
                                              Center(
                                                child: Text(
                                                  data.goalName!,
                                                  textAlign: TextAlign.center,
                                                  style: skranjiRegular(
                                                      fontSize: 13,
                                                      color: Colors.black),
                                                ),
                                              ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    }),
                              ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          Text(
                            "Progress",
                            style: skranjiRegular(fontSize: 16),
                          ),
                          Spacer(),
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(Routes.allOceans);
                            },
                            child: Text(
                              "View all",
                              style: skranjiRegular(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      if (controller.oceansModel != null)
                        ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: controller.oceansModel!.data!.length > 3
                                ? 3
                                : controller.oceansModel!.data!.length,
                            itemBuilder: (context, index) {
                              OceansData data =
                                  controller.oceansModel!.data![index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: CustomContainer(
                                  color: DynamicColors.whiteColor,
                                  buttonPrimaryColor: DynamicColors.buttonColor,
                                  buttonSecondaryColor:
                                      DynamicColors.buttonColor,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 10),
                                    child: Row(
                                      children: [
                                        CachedNetworkImage(
                                          imageUrl: data.image!,
                                          height: 50,
                                        ),
                                        SizedBox(
                                          width: 10,
                                        ),
                                        SizedBox(
                                          width: Utils.width(context) / 1.56,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                data.name!,
                                                style: skranjiRegular(
                                                    color: DynamicColors.black,
                                                    fontSize: 14),
                                              ),
                                              Row(
                                                children: [
                                                  Flexible(
                                                    flex: 3,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              30),
                                                      child:
                                                          LinearProgressIndicator(
                                                        color: DynamicColors
                                                            .buttonColor,
                                                        backgroundColor:
                                                            Colors.grey,
                                                        minHeight: 8,
                                                        value: double.parse(
                                                            data.percentage!),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Flexible(
                                                    flex: 3,
                                                    child: Text(
                                                      "${data.percentage} % complete",
                                                      style: skranjiRegular(
                                                          color: DynamicColors
                                                              .black,
                                                          fontSize: 9),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  // Flexible(
                                                  //   flex: 2,
                                                  //   child: Row(
                                                  //     children: [
                                                  //       Icon(
                                                  //         Icons
                                                  //             .watch_later_outlined,
                                                  //         color: DynamicColors
                                                  //             .buttonColor,
                                                  //         size: 15,
                                                  //       ),
                                                  //       Text(
                                                  //           getTimeMethod(data
                                                  //               .createdAt!
                                                  //               .toIso8601String()),
                                                  //           style: skranjiRegular(
                                                  //               color:
                                                  //                   DynamicColors
                                                  //                       .black,
                                                  //               fontSize: 9)),
                                                  //     ],
                                                  //   ),
                                                  // ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                    ],
                  ),
                );
        }),
      ),
    );
  }

  Widget streakWidget(context, image, value, title) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: CustomContainer(
        width: Utils.width(context) / 2.4,
        color: Colors.white,
        buttonSecondaryColor: DynamicColors.buttonColor,
        buttonPrimaryColor: DynamicColors.buttonColor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 10,
            ),
            svg.SvgPicture.asset(
              image,
              height: 50,
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              value.toString(),
              style: josefRegular(fontSize: 16, color: Colors.black),
            ),
            SizedBox(
              height: 5,
            ),
            Text(
              title,
              style: josefRegular(fontSize: 16, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}

class AchievementModel {
  String image;
  String price;
  String coins;

  AchievementModel({
    required this.image,
    required this.price,
    required this.coins,
  });
}

class AchievementCryptoModel {
  String image;
  String image2;
  String title;
  bool isActive;

  AchievementCryptoModel({
    required this.image,
    required this.image2,
    required this.title,
    this.isActive = false,
  });
}
