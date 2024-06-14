import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/loader.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';

class CompleteQuest extends StatefulWidget {
  CompleteQuest({super.key});

  @override
  State<CompleteQuest> createState() => _CompleteQuestState();
}

class _CompleteQuestState extends State<CompleteQuest> {
  int id = Get.arguments["id"];

  int timeText = Get.arguments["timeText"];

  DashboardController controller = Get.find();


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.isCompleteQuiz(controller.stagesModel!.data![0].stageId!,controller.stagesModel!.data![0].oceanId!,time: timeText );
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
                   if(controller.oceanCompletedModel != null) {
                      Get.offNamedUntil(Routes.dashboard,
                          ModalRoute.withName(Routes.dashboard));
                      controller.getOceansStages(controller.stagesModel!.data![0].oceanId!);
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

              if(controller.oceanCompletedModel == null){
                return Center(
                  child: LoaderClass(),
                );
              }else if(controller.oceanCompletedModel!.data == null){
                return SizedBox.shrink();
              }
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
                        "${controller.stagesModel!.data![0].name} completed",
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
                                "${double.parse(controller.oceanCompletedModel!.data!.accuracy!).toStringAsFixed(2)}%",
                                style: josefRegular(fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                      ),
                      controller.oceanCompletedModel!.data!.time == null?SizedBox.shrink(): SizedBox(
                        height: 20,
                      ),
                      controller.oceanCompletedModel!.data!.time == null?SizedBox.shrink(): CustomContainer(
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
                                controller.oceanCompletedModel!.data!.time??"",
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
                                controller.oceanCompletedModel!.data!.spendCoins.toString(),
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
            }),
          )),
    );
  }
}
