import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';

class CompleteQuest extends StatelessWidget {
  CompleteQuest({super.key});
  String accuracy = Get.arguments["accuracy"];
  String timeText = Get.arguments["timeText"];

  @override
  Widget build(BuildContext context) {
    return Container(
        height: Utils.height(context),
        width: Utils.width(context),
        decoration: BoxDecoration(
            gradient: LinearGradient(
          colors: [
            DynamicColors.secondaryColorLight,
            DynamicColors.primaryColor,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        )),
        child: Scaffold(
          bottomNavigationBar: SizedBox(
            height: kBottomNavigationBarHeight + 20,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
              child: CustomButton(
                text: "Continue",
                isLong: true,
                onTap: () {
                  Get.offNamedUntil(Routes.dashboard, ModalRoute.withName(Routes.dashboard));
                  Get.back();
                },
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                borderColor: Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                style: skranjiBold(
                    color: DynamicColors.buttonSecondaryColor, fontSize: 15),
              ),
            ),
          ),
          backgroundColor: Colors.transparent,
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  SizedBox(
                    height: kToolbarHeight,
                  ),
                  SvgPicture.asset(
                    "assets/check.svg",
                    height: 80,
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    "Stage 1 completed",
                    style: josefRegular(fontSize: 16),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    "Nice job reaching your goal!",
                    style:
                        josefRegular(fontSize: 15, fontWeight: FontWeight.w300),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  CustomContainer(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 10),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            "assets/accuracy.svg",
                            height: 30,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            "Accuracy",
                            style: josefRegular(fontSize: 16),
                          ),
                          Spacer(),
                          Text(
                            "$accuracy%",
                            style: josefRegular(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  CustomContainer(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 10),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            "assets/watch.svg",
                            height: 30,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            "Time",
                            style: josefRegular(fontSize: 16),
                          ),
                          Spacer(),
                          Text(
                            timeText,
                            style: josefRegular(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  CustomContainer(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 10),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            "assets/badge.svg",
                            height: 30,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            "Coins",
                            style: josefRegular(fontSize: 16),
                          ),
                          Spacer(),
                          Text(
                            "50",
                            style: josefRegular(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
