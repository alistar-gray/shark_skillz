import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/customColumnScrollView.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';

import '../Components/Buttons.dart';
import '../Components/Color.dart';
import '../Components/CustomAlert.dart';
import '../Components/Network/API.dart';
import '../Components/TextStyle.dart';

class Walkthroughscreen extends StatefulWidget {
  String? screen;
  String? title;
  String? description;

  Walkthroughscreen(
    this.screen, {
    super.key,
    this.title,
    this.description,
  });

  @override
  State<Walkthroughscreen> createState() => _WalkthroughscreenState();
}

class _WalkthroughscreenState extends State<Walkthroughscreen> {
  DashboardController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.withOpacity(0.8),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: widget.screen == "ocean"
            ? ColumnScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/gifs/jumping.gif",
                      height: 250,
                    ),
                    ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          decoration: BoxDecoration(
                              gradient: LinearGradient(
                            colors: [
                              DynamicColors.buttonPrimaryColor,
                              DynamicColors.buttonSecondaryColor,
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          )),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 1, left: 1, right: 1, bottom: 5),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 20),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: DynamicColors.whiteColor,
                                  border: Border.all(
                                      color: DynamicColors.textColor)),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    // "Welcome to Ocean",
                                    "A vast sea of knowledge awaits you. Each ocean has 15 stages, if you complete a stage you unlock the next one and earn badges as you go!",
                                    style: skranjiBold(
                                        color: Colors.black, fontSize: 19),
                                  ),
                                  // SizedBox(
                                  //   height: 5,
                                  // ),
                                  // Text(
                                  //   "Ocean!",
                                  //   style: skranjiBold(
                                  //       color: DynamicColors.black, fontSize: 15),
                                  // ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  // Text(
                                  //   oceanString,
                                  //   textAlign: TextAlign.center,
                                  //   style: skranjiRegular(
                                  //       color: DynamicColors.black, fontSize: 15),
                                  // ),
                                  AnimatedTextKit(
                                    repeatForever: false,
                                    isRepeatingAnimation: false,
                                    // key: ValueKey<int>(
                                    //     controller.dashboardIndex.value),
                                    animatedTexts: [
                                      TypewriterAnimatedText(oceanString,
                                          textStyle: skranjiRegular(
                                              color: DynamicColors.black,
                                              fontSize: 15)),
                                    ],
                                    onTap: () {
                                      print("Tap Event");
                                    },
                                  ),
                                  Divider(
                                    color: DynamicColors.buttonColor,
                                  ),
                                  AnimatedTextKit(
                                    // key: ValueKey<int>(
                                    //     controller.dashboardIndex.value),
                                    repeatForever: false,
                                    isRepeatingAnimation: false,
                                    animatedTexts: [
                                      TypewriterAnimatedText(dashboardString,
                                          textStyle: skranjiRegular(
                                              color: DynamicColors.black,
                                              fontSize: 15)),
                                    ],
                                    onTap: () {
                                      print("Tap Event");
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )),
                    SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      width: 100,
                      child: CustomButton(
                        text: "Yes",
                        isLong: true,
                        onTap: () {
                          // Api.singleton.sp.write("isOceanDialog", true);
                          controller.dashboardIndex.value++;
                        },
                        padding:
                            EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                        borderColor: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        style: skranjiBold(
                            color: DynamicColors.buttonSecondaryColor,
                            fontSize: 15),
                      ),
                    ),
                  ],
                ),
              )
            : ColumnScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/gifs/jumping.gif",
                      height: Utils.height(context) / 3,
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          decoration: BoxDecoration(
                              gradient: LinearGradient(
                            colors: [
                              DynamicColors.buttonPrimaryColor,
                              DynamicColors.buttonSecondaryColor,
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          )),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 1, left: 1, right: 1, bottom: 5),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 20),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: DynamicColors.whiteColor,
                                  border: Border.all(
                                      color: DynamicColors.textColor)),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    widget.title!,
                                    style: skranjiBold(
                                      color: Colors.black,
                                      fontSize: 19,
                                    ),
                                  ),
                                  // SizedBox(
                                  //   height: 5,
                                  // ),
                                  // Text(
                                  //   "Ocean!",
                                  //   style: skranjiBold(
                                  //       color: DynamicColors.black, fontSize: 15),
                                  // ),
                                  SizedBox(
                                    height: 5,
                                  ),

                                  AnimatedTextKit(
                                    key: ValueKey<int>(
                                        controller.dashboardIndex.value),
                                    repeatForever: false,
                                    isRepeatingAnimation: false,
                                    animatedTexts: [
                                      TypewriterAnimatedText(
                                          widget.description!,
                                          textStyle: skranjiRegular(
                                              color: DynamicColors.black,
                                              fontSize: 15)),
                                    ],
                                    onTap: () {
                                      print("Tap Event");
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )),
                    SizedBox(
                      height: 30,
                    ),
                    SizedBox(
                      width: 100,
                      child: CustomButton(
                        text: "Yes",
                        isLong: true,
                        onTap: () {
                          controller.dashboardIndex.value++;
                          if (controller.dashboardIndex.value == 4) {
                            Api.singleton.sp.write("isOceanDialog", true);
                            Api.singleton.sp.write("fromSignup", false);
                          }
                        },
                        padding:
                            EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                        borderColor: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        style: skranjiBold(
                            color: DynamicColors.buttonSecondaryColor,
                            fontSize: 15),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
