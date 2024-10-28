import 'dart:async';

import 'package:bot_toast/bot_toast.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/loader.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/model/stagesData.dart';
import 'package:sharkSkills/dashboard/view/quest/view/questQA.dart';

class QuestQuiz extends StatefulWidget {
  QuestQuiz({
    super.key,
  });

  @override
  State<QuestQuiz> createState() => _QuestQuizState();
}

class _QuestQuizState extends State<QuestQuiz> {
  RxInt pageIndex = 0.obs;
  DashboardController controller = Get.find();
  int questId = Get.arguments["id"];
  int oceanId = Get.arguments["oceanId"];
  final RxInt _counter = int.parse(Get.arguments["time"].toString()).obs;
  String level = Get.arguments["level"];
  String type = Get.arguments["type"];
  var time = Get.arguments["time"];
  int count = 0;
  // final RxInt _counter = 0.obs;
  Timer? _timer;
  final CarouselSliderController carouselController =
      CarouselSliderController();

  void startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      _counter.value--;
      count++;
      timerText(); // Call timerText function after decrementing counter
    });
  }

  String timerText() {
    int minutes = _counter.value ~/ 60;
    int seconds = _counter.value % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void initState() {
    print(_counter);
    controller.questionsModel = null;
    controller.questQA(oceanId, level, type, questId);

    Future.delayed(Duration(seconds: 2), () {
      startTimer();
    });
    super.initState();
    // startTimer();
  }

  // showAlert() {
  //   Alert(
  //     onWillPopActive: true,
  //     context: context,
  //     title:
  //         "Your coins will be lost if you go back without answering question!! Do you still want to go back?",
  //     closeIcon: SizedBox.shrink(),
  //     content: Column(
  //       children: [
  //         SizedBox(
  //           height: 20,
  //         ),
  //         Padding(
  //           padding: const EdgeInsets.symmetric(horizontal: 15),
  //           child: Row(
  //             children: [
  //               CustomContainer(
  //                 color: DynamicColors.accentColor,
  //                 buttonSecondaryColor: DynamicColors.accentColor,
  //                 buttonPrimaryColor: DynamicColors.accentColor,
  //                 onTap: () {
  //                   Get.back();
  //                 },
  //                 padding: EdgeInsets.symmetric(vertical: 12, horizontal: 30),
  //                 borderColor: Colors.transparent,
  //                 borderRadius: BorderRadius.circular(10),
  //                 child: Text(
  //                   "Cancel",
  //                   style:
  //                       skranjiBold(color: DynamicColors.black, fontSize: 15),
  //                 ),
  //               ),
  //               SizedBox(
  //                 width: 10,
  //               ),
  //               CustomButton(
  //                 text: "Go Back",
  //                 isLong: true,
  //                 onTap: () {
  //                   Get.offNamedUntil(Routes.dashboard,
  //                       ModalRoute.withName(Routes.dashboard));
  //                   // controller.getAllStages(widget.id,widget.stage.oceanId!);
  //                   Get.back();
  //                 },
  //                 padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
  //                 borderColor: Colors.transparent,
  //                 borderRadius: BorderRadius.circular(10),
  //                 style: skranjiBold(
  //                     color: DynamicColors.buttonSecondaryColor, fontSize: 15),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ],
  //     ),
  //     style: AlertStyle(
  //         titleStyle:
  //             josefRegular(color: Colors.black, fontWeight: FontWeight.w200),
  //         backgroundColor: DynamicColors.whiteColor,
  //         animationDuration: Duration(milliseconds: 400),
  //         animationType: AnimationType.fromTop,
  //         alertAlignment: Alignment.center,
  //         isButtonVisible: false,
  //         isOverlayTapDismiss: false),
  //   ).show();
  // }

  int? answerId;
  int? questionId;
  int? lessonId;
  int carouselIndex = 0;
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (_, value) {
        controller.questionsModel = null;
      },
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
            backgroundColor: Colors.transparent,
            body: GetBuilder<DashboardController>(
                //     initState: (a) {
                //   controller.coinsDetect(controller.stagesModel!.data![0].stageId!,
                //       controller.stagesModel!.data![0].oceanId!);
                // },
                builder: (controller) {
              if (controller.questionsModel == null) {
                return Center(
                  child: LoaderClass(),
                );
              }
              if (controller.questionsModel!.questions!.isEmpty) {
                return Column(
                  children: [
                    SizedBox(height: 40),
                    Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(mainAxisSize: MainAxisSize.max, children: [
                          Flexible(
                              flex: 2,
                              child: IconButton(
                                icon: Icon(Icons.close),
                                color: Colors.white,
                                onPressed: () {
                                  Get.back();
                                },
                              )),
                        ])),
                    Spacer(),
                    Text(
                      "No questions found",
                      style: TextStyle(color: Colors.white, fontSize: 22),
                    ),
                    Spacer(
                      flex: 2,
                    ),
                  ],
                );
              }
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 40),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Flexible(
                              flex: 2,
                              child: IconButton(
                                icon: Icon(Icons.close),
                                color: Colors.white,
                                onPressed: () {
                                  Get.back();
                                },
                              )),
                          Flexible(
                              flex: 8,
                              child: controller
                                      .questionsModel!.questions!.isEmpty
                                  ? SizedBox.shrink()
                                  : Obx(() {
                                      print(
                                          "page index is ${1 / (6 - (pageIndex.value + 1))}");
                                      return LinearProgressIndicator(
                                        value: (pageIndex.value) *
                                            (1 /
                                                controller.questionsModel!
                                                    .questions!.length),
                                        color:
                                            DynamicColors.buttonSecondaryColor,
                                        minHeight: 25,
                                        borderRadius: BorderRadius.circular(15),
                                      );
                                    }))
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    CarouselSlider.builder(
                        carouselController: carouselController,
                        itemCount: controller.questionsModel!.questions!.length,
                        itemBuilder: (BuildContext context, int index,
                            int pageViewIndex) {
                          Question questions =
                              controller.questionsModel!.questions![index];

                          // controller.update();
                          // controller.remainingQuestions =
                          //     controller.totalQuestions;
                          // RxInt remainingQuestions =
                          //     controller.questionsModel!.questions!.length.obs;

                          return Scaffold(
                            backgroundColor: Colors.transparent,
                            body: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  child: Row(
                                    children: [
                                      // Obx(() {
                                      //   return
                                      CustomContainer(
                                        width: 80,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 5, vertical: 7),
                                          child: Center(
                                            child: Text(
                                              "${controller.remainingQuestions.toString()} / ${controller.totalQuestions.toString()}",
                                              style: skranjiRegular(
                                                  fontSize: 16,
                                                  color: DynamicColors
                                                      .buttonSecondaryColor),
                                            ),
                                          ),
                                        ),
                                      ),
                                      // })
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                              flex: 7,
                                              child: Text(
                                                questions.question!,
                                                style: skranjiRegular(
                                                    fontSize: 16),
                                              )),
                                          if (type == "challenge")
                                            Expanded(
                                                flex: 2,
                                                child: CustomContainer(
                                                  child: Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 5,
                                                        vertical: 7),
                                                    child: Center(
                                                      child: Obx(() {
                                                        return Text(
                                                          timerText(),
                                                          style: skranjiRegular(
                                                              fontSize: 16,
                                                              color: DynamicColors
                                                                  .buttonSecondaryColor),
                                                        );
                                                      }),
                                                    ),
                                                  ),
                                                ))
                                        ],
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      QuestionAnswerList(
                                          questions: questions,
                                          lessonId: questId,
                                          onTap: (oId, aId, qId, lId) {
                                            answerId = aId;
                                            questionId = qId;
                                            lessonId = lId;
                                          }),
                                    ],
                                  ),
                                ),
                                Spacer(),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 10, horizontal: 20),
                                  child: CustomContainer(
                                    onTap: () {
                                      if (pageIndex.value >=
                                          controller.questionsModel!.questions!
                                                  .length -
                                              1) {
                                        ///TODO
                                        _timer?.cancel();
                                        int timeText = count;

                                        if (index >=
                                            controller.questionsModel!
                                                    .questions!.length -
                                                1) {
                                          controller.questAddQuestionAnswer(
                                              oceanId,
                                              answerId!,
                                              questionId!,
                                              type,
                                              questId);
                                          answerId = null;
                                          questionId = null;
                                          Get.offNamed(Routes.completeQuest,
                                              arguments: {
                                                "id": questId,
                                                "oceanId": oceanId,
                                                "timeText": timeText,
                                                "type": type,
                                              });
                                        } else {
                                          controller.pageController.nextPage(
                                              duration:
                                                  Duration(milliseconds: 10),
                                              curve: Curves.linear);
                                          controller.questAddQuestionAnswer(
                                              oceanId,
                                              answerId!,
                                              questionId!,
                                              type,
                                              questId);
                                          answerId = null;
                                          questionId = null;
                                          controller.indexed.value = 0;

                                          ///Todo
                                        }
                                      } else {
                                        if (answerId != null) {
                                          controller.questAddQuestionAnswer(
                                              oceanId,
                                              answerId!,
                                              questionId!,
                                              type,
                                              questId);

                                          answerId = null;
                                          questionId = null;
                                          lessonId = null;
                                          carouselIndex = carouselIndex + 1;
                                          controller.nextQuestion();
                                          carouselController.nextPage();
                                        } else {
                                          BotToast.showText(
                                              text: "Please select any answer");
                                        }
                                      }
                                    },
                                    width: Utils.width(context),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 15),
                                      child: Center(
                                        child: Text(
                                          "Continue",
                                          style: skranjiRegular(
                                              fontSize: 16,
                                              color: DynamicColors
                                                  .buttonSecondaryColor),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                              ],
                            ),
                          );
                        },
                        options: CarouselOptions(
                          height: Utils.height(context) / 1.15,
                          initialPage: 0,
                          enableInfiniteScroll: false,
                          reverse: false,
                          autoPlay: false,
                          autoPlayInterval: Duration(seconds: 3),
                          autoPlayAnimationDuration:
                              Duration(milliseconds: 800),
                          autoPlayCurve: Curves.fastOutSlowIn,
                          enlargeCenterPage: false,
                          scrollPhysics: NeverScrollableScrollPhysics(),
                          aspectRatio: 16 / 9,
                          viewportFraction: 1,
                          onPageChanged: (value, reason) {
                            pageIndex.value = value;
                          },
                          scrollDirection: Axis.horizontal,
                        )),
                  ],
                ),
              );
            }),
          )),
    );
  }
}
