import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/CustomAlert.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/customPaint.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/model/challengesModel.dart';

class Quest extends StatelessWidget {
  Quest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.secondaryColor.withOpacity(0.8),
      appBar: AppBar(
        elevation: 5,
        backgroundColor: DynamicColors.secondaryColor,
        automaticallyImplyLeading: false,
        title: Text(
          "Quest",
          style: skranjiRegular(color: DynamicColors.whiteColor),
        ),
        centerTitle: true,
        actions: [
          CustomContainer(
            onTap: () {
              Get.toNamed(Routes.courses);
            },
            borderRadius: BorderRadius.circular(3),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Switch Ocean",
                    style: skranjiRegular(
                        color: DynamicColors.buttonSecondaryColor,
                        fontSize: 14),
                  ),
                  SizedBox(
                    width: 3,
                  ),
                  SvgPicture.asset("assets/refresh.svg")
                ],
              ),
            ),
          ),
          SizedBox(
            width: 5,
          )
        ],
      ),
      body: GetBuilder<DashboardController>(
        builder: (controller) {
          if (controller.questModel == null) {
            return SizedBox.shrink();
          }
          return Padding(
            padding: const EdgeInsets.only(top: 20, left: 15, right: 15),
            child: ListView.builder(
              itemCount: controller.questModel!.data!.data!.length,
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              // physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                ChallengesResult data =
                    controller.questModel!.data!.data![index];
                return CustomContainer(
                  buttonPrimaryColor: DynamicColors.buttonLightSecondaryColor,
                  buttonSecondaryColor: DynamicColors.buttonLightSecondaryColor,
                  color: DynamicColors.buttonLightColor,
                  borderRadius: BorderRadius.circular(3),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 15,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              flex: 9,
                              child: CustomPaint(
                                // size: Size(Utils.width(context)/1.5, (Utils.width(context)/1.5*0.168141592920354).toDouble()), //You can Replace [WIDTH] with your desired width for Custom Paint and height will be calculated automatically
                                painter: TagCustomPainter(),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 10, top: 10, bottom: 10),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SvgPicture.asset(
                                        "assets/bottom/quest.svg",
                                        height: 20,
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Flexible(
                                        child: Text(
                                          data.ocean!.name!,
                                          style: skranjiRegular(
                                              color: DynamicColors.whiteColor,
                                              fontSize: 13),
                                        ),
                                      ),
                                      // SizedBox(
                                      //   width: 40,
                                      // ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Flexible(
                              flex: 3,
                              child: Text(
                                data.level == "very_hard"
                                    ? "Very Hard"
                                    : data.level!.capitalizeFirst!,
                                style: skranjiRegular(
                                    color: DynamicColors.primaryColor,
                                    fontSize: 15),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Row(
                          children: [
                            Expanded(
                              flex: 6,
                              child: CustomContainer(
                                height: 100,
                                contentPadding: EdgeInsets.all(2),
                                color: DynamicColors.primaryColor,
                                borderRadius: BorderRadius.circular(3),
                                child: Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.vertical,
                                    child: HtmlWidget(
                                      (data.level == "easy" ||
                                              data.level == "medium")
                                          ? "Score 8/10 or more to unlock the next level."
                                          : "Score 8/10 or more and you have completed the quests in this ocean. Lets Go!",
                                      // data.description!, //need to change here
                                      textStyle: skranjiRegular(fontSize: 14),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              flex: 4,
                              child: CustomContainer(
                                height: 100,
                                contentPadding: EdgeInsets.all(2),
                                color: DynamicColors.primaryColor,
                                borderRadius: BorderRadius.circular(3),
                                child: Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Column(
                                    children: [
                                      Text(
                                        "Reward",
                                        style: skranjiRegular(
                                            color: DynamicColors
                                                .buttonSecondaryColor),
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset("assets/badge.svg"),
                                          SizedBox(
                                            width: 2,
                                          ),
                                          Text(
                                            data.rewardPrice.toString(),
                                            style: skranjiRegular(
                                                color: DynamicColors
                                                    .buttonSecondaryColor),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: DynamicColors.primaryColor,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Center(
                              child: Text(
                                "${data.correctAnswer! > data.questionsCount! ? data.questionsCount : data.correctAnswer}/${data.totalQuestions}",
                                style: skranjiRegular(
                                    color: DynamicColors.buttonSecondaryColor),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        CustomButton(
                          text: "Start",
                          onTap: () {
                            alertCustomMethod(context,
                                titleText:
                                    "It costs 10 shark coins to enter a quest but you do earn 20 shark coins if you get more than 8/10. Are you sure you want to proceed?",
                                buttonText: "Yes",
                                buttonText2: "No", click: () {
                              Get.back();
                              if (data.isActive == true) {
                                Get.toNamed(
                                  Routes.questQuiz,
                                  arguments: {
                                    "id": data.id,
                                    "oceanId": data.oceanId,
                                    "level": data.level,
                                    "time": data.time,
                                    "type": "quest",
                                  },
                                );
                              }
                            }, click2: () {
                              Get.back();
                            }, theme: DynamicColors.primaryColor);
                          },
                          padding: EdgeInsets.symmetric(
                              vertical: 12, horizontal: 40),
                          borderColor: Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          style: skranjiBold(
                            color: DynamicColors.buttonSecondaryColor,
                            fontSize: 15,
                          ),
                          child: data.isActive == true
                              ? null
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.lock,
                                      color: Colors.grey,
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "Locked",
                                      style: skranjiBold(
                                          color: Colors.grey, fontSize: 15),
                                    ),
                                  ],
                                ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class QuestModel {
  String type;
  String question;
  String reward;

  QuestModel({
    required this.type,
    required this.question,
    required this.reward,
  });
}
