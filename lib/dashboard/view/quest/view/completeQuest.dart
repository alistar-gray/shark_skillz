import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/loader.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/model/completeChallengeModel.dart';
import 'package:sharkSkills/dashboard/model/leaderboardModel.dart';

class CompleteQuest extends StatefulWidget {
  CompleteQuest({super.key});

  @override
  State<CompleteQuest> createState() => _CompleteQuestState();
}

class _CompleteQuestState extends State<CompleteQuest> {
  int id = Get.arguments["id"];
  int? oceanId = Get.arguments["oceanId"];

  int? timeText = Get.arguments["timeText"];
  String? type = Get.arguments["type"];

  DashboardController controller = Get.find();
  CompleteChallengeModel? model;

  @override
  void initState() {
    print("in complete quiz init :: $type");
    super.initState();
    if (type == null) {
      runCompleteMiniQuiz();

      // print("run isCompleteMiniQuiz");

      // controller.isCompleteMiniQuiz(
      //     controller.miniQuizModel!.data!.stageId!,
      //     controller.miniQuizModel!.data!.oceanId!,
      //     controller.miniQuizModel!.data!.id!,
      //     time: timeText);
    } else {
      getModel();
    }
  }

  Future<void> runCompleteMiniQuiz() async {
    // await Future.delayed(Duration(seconds: 2));
    print("run isCompleteMiniQuiz");

    controller.isCompleteMiniQuiz(
        controller.miniQuizModel!.data!.stageId!,
        controller.miniQuizModel!.data!.oceanId!,
        controller.miniQuizModel!.data!.id!,
        time: timeText);
  }

  getModel() async {
    model = await controller.completeQuest(oceanId!, id, timeText!, type!);
    controller.update();
    if (type == "quest") {
      print("in getModel - if");
      controller.getQuest(oceanId);
    } else {
      print("in getModel - else");
      controller.getChallenges(oceanId);
      controller.getLeaderBoard(oceanId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Container(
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
                    controller.getUserDetails();
                    if (type == null) {
                      if (controller.oceanCompletedModel != null) {
                        Get.offNamedUntil(Routes.dashboard,
                            ModalRoute.withName(Routes.dashboard));
                        controller.getOceansStages(
                            controller.stagesModel!.data![0].oceanId!);
                        Get.back();
                      }
                    } else {
                      Get.offNamedUntil(Routes.dashboard,
                          ModalRoute.withName(Routes.dashboard));
                      Get.back();
                    }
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
            body: GetBuilder<DashboardController>(builder: (controller) {
              if (type == null) {
                if (controller.oceanCompletedModel == null) {
                  return Center(
                      // child: LoaderClass(),
                      child: SizedBox.shrink());
                } else if (controller.oceanCompletedModel!.data == null) {
                  return SizedBox.shrink();
                }

                return buildSingleChildScrollView(controller);
              } else {
                if (model == null) {
                  return Center(
                    child: LoaderClass(),
                  );
                }

                return CompleteQuizWidget(
                  data: model!.data!,
                  type: type!,
                );
              }
            }),
          )),
    );
  }

  Widget buildSingleChildScrollView(DashboardController controller) {
    return SingleChildScrollView(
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
              "${controller.miniQuizModel?.data?.name ?? ""} completed",
              style: josefRegular(fontSize: 16),
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              // double.parse(controller.oceanCompletedModel!.data!.accuracy!) < 80
              //     ? "Please try again to move to the next level of quest"
              //     :
              "Nice job reaching your goal!",
              style: josefRegular(fontSize: 15, fontWeight: FontWeight.w300),
            ),
            SizedBox(
              height: 30,
            ),
            CustomContainer(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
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
                      "${double.parse(controller.oceanCompletedModel?.data?.accuracy ?? "0").toStringAsFixed(2)}%",
                      style: josefRegular(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            controller.oceanCompletedModel!.data!.time == null
                ? SizedBox.shrink()
                : SizedBox(
                    height: 20,
                  ),
            controller.oceanCompletedModel!.data!.time == null
                ? SizedBox.shrink()
                : CustomContainer(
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
                            controller.oceanCompletedModel?.data?.time ?? "",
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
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
                      "Spent Coins",
                      style: josefRegular(fontSize: 16),
                    ),
                    Spacer(),
                    Text(
                      controller.oceanCompletedModel?.data?.spendCoins
                              .toString() ??
                          "",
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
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
                      "Reward Coins",
                      style: josefRegular(fontSize: 16),
                    ),
                    Spacer(),
                    Text(
                      controller.oceanCompletedModel?.data?.rewardCoins
                              .toString() ??
                          "",
                      style: josefRegular(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CompleteQuizWidget extends StatelessWidget {
  CompleteQuizWidget({super.key, required this.data, required this.type});

  LeaderboardData data;
  String type;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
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
              // double.parse(data.accuracy!) < 80
              //     ? type == "quest"
              //         ? "Quest Failed"
              //         : "Challenge Failed"
              //     :
              "${type.capitalizeFirst} completed",
              style: josefBold(fontSize: 16),
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                // double.parse(data.accuracy!) < 80
                //     ? type == "quest"
                //         ? "Please try again to move to the next level of quest"
                //         : "Please try again. A minimum of 80% accuracy is required to pass."
                //     :
                "Nice job reaching your goal!",
                textAlign: TextAlign.center,
                style: josefBold(fontSize: 15, fontWeight: FontWeight.w300),
              ),
            ),
            SizedBox(
              height: 30,
            ),
            CustomContainer(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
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
                      "${double.parse(data.accuracy ?? "0").toStringAsFixed(2)}%",
                      style: josefRegular(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            if (type == "challenge")
              SizedBox(
                height: 20,
              ),
            if (type == "challenge")
              CustomContainer(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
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
                        data.time.toString(),
                        style: josefRegular(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            SizedBox(
              height: 20,
            ),
            // double.parse(data.accuracy!) < 80
            //     ? SizedBox.shrink()
            //     :
            CustomContainer(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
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
                      "Reward",
                      style: josefRegular(fontSize: 16),
                    ),
                    Spacer(),
                    Text(
                      data.challenge?.rewardPrice.toString() ?? "20",
                      style: josefRegular(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
