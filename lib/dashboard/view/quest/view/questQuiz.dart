import 'dart:async';
import 'dart:developer';

import 'package:audioplayers/audioplayers.dart';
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

import '../../../../Components/CustomAlert.dart';
import '../../../../Components/audioPlayer.dart';

class QuestQuiz extends StatefulWidget with WidgetsBindingObserver {
  QuestQuiz({
    super.key,
  });

  @override
  State<QuestQuiz> createState() => _QuestQuizState();
}

class _QuestQuizState extends State<QuestQuiz> {
  RxInt pageIndex = 0.obs;
  var minutes = 0.obs;
  var seconds = 0.obs;
  Timer? timer;
  DashboardController controller = Get.find();
  final AudioPlayerService audioService = Get.find<AudioPlayerService>();

  int questId = Get.arguments["id"];
  int oceanId = Get.arguments["oceanId"];
  // final RxInt _counter = int.parse(Get.arguments["time"].toString()).obs;
  final time = int.parse(Get.arguments["time"].toString());
  String level = Get.arguments["level"];
  String type = Get.arguments["type"];
  // var time = Get.arguments["time"];
  // int count = 0;
  // final RxInt _counter = 0.obs;
  // Timer? _timer;
  final CarouselSliderController carouselController =
      CarouselSliderController();

  // void startTimer() {
  //   _timer = Timer.periodic(Duration(seconds: 1), (timer) {
  //     _counter.value--;
  //     count++;
  //     timerText(); // Call timerText function after decrementing counter
  //   });
  // }

  // String timerText() {
  //   int minutes = _counter.value ~/ 60;
  //   int seconds = _counter.value % 60;
  //   return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  // }

  @override
  void initState() {
    autoPlayAudio();
    Future.delayed(Duration(seconds: 2), () {
      if (type == "challenge") {
        startTimer(
          time,
          // ignore: use_build_context_synchronously
          context,
        );
      }
    });

    super.initState();
    // startTimer();
  }

  bool isSubmitted = false;
  int qsNumber = 0;

  void startTimer(int initialMinutes, BuildContext context) {
    minutes.value = initialMinutes;
    seconds.value = 0;

    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (seconds.value == 0) {
        if (minutes.value == 0) {
          timer.cancel();
          animationsAlert(
              context: context,
              fromChallenge: true,
              onPressed: () {
                // controller.questAddQuestionAnswer(
                //     oceanId, answerId!, questionId!, type, questId);
                answerId = null;
                questionId = null;
                int totalSeconds = stopTimer();
                audioService.stop();
                Get.back();
                Get.offNamed(Routes.completeQuest, arguments: {
                  "id": questId,
                  "oceanId": oceanId,
                  "timeText": totalSeconds,
                  "type": type,
                });
              });
        } else {
          minutes.value -= 1;
          seconds.value = 59;
        }
      } else {
        seconds.value -= 1;
      }
    });
  }

  int stopTimer() {
    timer?.cancel();
    var time = (minutes.value * 60) + seconds.value;

    print(time);
    return time;
    // return "${minutes.value.toString().padLeft(2, '0')}:${seconds.value.toString().padLeft(2, '0')}";
  }

  autoPlayAudio() async {
    controller.questionsModel = null;
    await controller.questQA(oceanId, level, type, questId);

    Question question = controller.questionsModel!.questions![0];
    var audio = question.questionAudio;
    if (audio != null) {
      audioService.play(audio);
    }
  }

  @override
  void dispose() {
    timer?.cancel();

    audioService.stop();

    super.dispose();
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
  int? isCorrect;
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
            body: GetBuilder<DashboardController>(builder: (controller) {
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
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
                                                          '${minutes.value.toString().padLeft(2, '0')}:${seconds.value.toString().padLeft(2, '0')}',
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
                                      questions.questionAudio == null
                                          ? SizedBox()
                                          : Obx(() {
                                              return Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  CustomContainer(
                                                    width: 50,
                                                    child: Center(
                                                        child: Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 5,
                                                          vertical: 5),
                                                      child: GestureDetector(
                                                          onTap: () {
                                                            audioService
                                                                .togglePlayPause(
                                                                    questions
                                                                        .questionAudio!);
                                                          },
                                                          child: Icon(
                                                            size: 17,
                                                            color: DynamicColors
                                                                .buttonSecondaryColor,
                                                            audioService.playerState
                                                                        .value ==
                                                                    PlayerState
                                                                        .playing
                                                                ? Icons.pause
                                                                : Icons
                                                                    .play_arrow,
                                                          )),
                                                    )),
                                                  ),
                                                  Expanded(
                                                    child: Column(
                                                      children: [
                                                        Slider(
                                                          activeColor: DynamicColors
                                                              .buttonSecondaryColor,
                                                          onChanged: (value) {
                                                            final durationValue =
                                                                audioService
                                                                    .duration
                                                                    .value;
                                                            if (durationValue ==
                                                                Duration.zero) {
                                                              return;
                                                            }
                                                            final newPosition =
                                                                value *
                                                                    durationValue
                                                                        .inMilliseconds;
                                                            audioService.player!
                                                                .seek(Duration(
                                                                    milliseconds:
                                                                        newPosition
                                                                            .round()));
                                                          },
                                                          value: (audioService
                                                                          .position
                                                                          .value
                                                                          .inMilliseconds >
                                                                      0 &&
                                                                  audioService
                                                                          .position
                                                                          .value
                                                                          .inMilliseconds <
                                                                      audioService
                                                                          .duration
                                                                          .value
                                                                          .inMilliseconds)
                                                              ? audioService
                                                                      .position
                                                                      .value
                                                                      .inMilliseconds /
                                                                  audioService
                                                                      .duration
                                                                      .value
                                                                      .inMilliseconds
                                                              : 0.0,
                                                        ),
                                                        // Obx(() {
                                                        //   final positionText =
                                                        //       controller
                                                        //           .position.value
                                                        //           .toString()
                                                        //           .split('.')
                                                        //           .first;
                                                        //   final durationText =
                                                        //       controller
                                                        //           .duration.value
                                                        //           .toString()
                                                        //           .split('.')
                                                        //           .first;
                                                        //   return Row(
                                                        //     // mainAxisAlignment:
                                                        //     //     MainAxisAlignment.end,
                                                        //     children: [
                                                        //       Text(
                                                        //         controller.position
                                                        //                     .value !=
                                                        //                 Duration.zero
                                                        //             ? '$positionText / $durationText'
                                                        //             : durationText,
                                                        //         style: skranjiRegular(
                                                        //             fontSize: 16),
                                                        //       ),
                                                        //     ],
                                                        //   );
                                                        // }),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              );
                                            }),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      QuestionAnswerList(
                                          questions: questions,
                                          lessonId: questId,
                                          isSubmitted: isSubmitted,
                                          onTap: (oId, aId, qId, lId, isCor) {
                                            answerId = aId;
                                            questionId = qId;
                                            lessonId = lId;
                                            isCorrect = isCor;
                                          }),
                                    ],
                                  ),
                                ),
                                Spacer(),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 10, horizontal: 20),
                                  child: CustomContainer(
                                    onTap: () async {
                                      if (answerId == null) {
                                        BotToast.showText(
                                            text: "Please select any answer");
                                        return;
                                      }

                                      print("type :: $type");
                                      if (type == "challenge") {
                                        if (pageIndex.value >=
                                            controller.questionsModel!
                                                    .questions!.length -
                                                1) {
                                          timer!.cancel();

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
                                            int totalSeconds = stopTimer();
                                            audioService.stop();
                                            Get.offNamed(Routes.completeQuest,
                                                arguments: {
                                                  "id": questId,
                                                  "oceanId": oceanId,
                                                  "timeText": totalSeconds,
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
                                            audioService.stop();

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
                                            audioService.stop();

                                            carouselController.nextPage();
                                          } else {
                                            audioService.stop();
                                            BotToast.showText(
                                                text:
                                                    "Please select any answer");
                                          }
                                        }
                                        audioService.stop();
                                      } else {
                                        if (isSubmitted) {
                                          print("in isSubmitted");

                                          if (pageIndex.value >=
                                              controller.questionsModel!
                                                      .questions!.length -
                                                  1) {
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
                                              int totalSeconds = stopTimer();
                                              audioService.stop();
                                              Get.offNamed(Routes.completeQuest,
                                                  arguments: {
                                                    "id": questId,
                                                    "oceanId": oceanId,
                                                    "timeText": totalSeconds,
                                                    "type": type,
                                                  });
                                            } else {
                                              controller.pageController
                                                  .nextPage(
                                                      duration: Duration(
                                                          milliseconds: 10),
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
                                              audioService.stop();

                                              ///Todo
                                            }
                                          } else {
                                            if (answerId != null) {
                                              print("in iff");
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
                                              audioService.stop();
                                              // Get.back();

                                              carouselController.nextPage();
                                            } else {
                                              print("in elsee");
                                              Get.back();
                                              audioService.stop();
                                              BotToast.showText(
                                                  text:
                                                      "Please select any answer");
                                            }
                                          }
                                          audioService.stop();
                                          isSubmitted = false;
                                          setState(() {});
                                        } else {
                                          isSubmitted = true;
                                          setState(() {});
                                          animationsAlert(
                                              answerId: answerId,
                                              context: context,
                                              isCorrect:
                                                  isCorrect == 1 ? true : false,
                                              level: level,
                                              fromQuest: true,
                                              onPressed: () {}
                                              // onPressed: () {
                                              //   if (pageIndex.value >=
                                              //       controller.questionsModel!
                                              //               .questions!.length -
                                              //           1) {
                                              //     // _timer?.cancel();
                                              //     if (type == "challenge") {
                                              //       timer!.cancel();
                                              //     }
                                              //     // int timeText = count;

                                              //     if (index >=
                                              //         controller.questionsModel!
                                              //                 .questions!.length -
                                              //             1) {
                                              //       controller
                                              //           .questAddQuestionAnswer(
                                              //               oceanId,
                                              //               answerId!,
                                              //               questionId!,
                                              //               type,
                                              //               questId);
                                              //       answerId = null;
                                              //       questionId = null;
                                              //       int totalSeconds =
                                              //           stopTimer();
                                              //       audioService.stop();
                                              //       Get.offNamed(
                                              //           Routes.completeQuest,
                                              //           arguments: {
                                              //             "id": questId,
                                              //             "oceanId": oceanId,
                                              //             "timeText":
                                              //                 totalSeconds,
                                              //             "type": type,
                                              //           });
                                              //     } else {
                                              //       controller.pageController
                                              //           .nextPage(
                                              //               duration: Duration(
                                              //                   milliseconds: 10),
                                              //               curve: Curves.linear);
                                              //       controller
                                              //           .questAddQuestionAnswer(
                                              //               oceanId,
                                              //               answerId!,
                                              //               questionId!,
                                              //               type,
                                              //               questId);
                                              //       answerId = null;
                                              //       questionId = null;
                                              //       controller.indexed.value = 0;
                                              //       audioService.stop();

                                              //       ///Todo
                                              //     }
                                              //   } else {
                                              //     if (answerId != null) {
                                              //       controller
                                              //           .questAddQuestionAnswer(
                                              //               oceanId,
                                              //               answerId!,
                                              //               questionId!,
                                              //               type,
                                              //               questId);

                                              //       answerId = null;
                                              //       questionId = null;
                                              //       lessonId = null;
                                              //       carouselIndex =
                                              //           carouselIndex + 1;
                                              //       controller.nextQuestion();
                                              //       audioService.stop();
                                              //       Get.back();

                                              //       carouselController.nextPage();
                                              //     } else {
                                              //       Get.back();
                                              //       audioService.stop();
                                              //       BotToast.showText(
                                              //           text:
                                              //               "Please select any answer");
                                              //     }
                                              //   }
                                              //   audioService.stop();
                                              // }
                                              );

                                          await Future.delayed(
                                              Duration(seconds: 2));
                                          Get.back();
                                        }
                                      }
                                    },
                                    width: Utils.width(context),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 15),
                                      child: Center(
                                        child: Text(
                                          type != "challenge"
                                              ? isSubmitted
                                                  ? "Continue"
                                                  : "Submit"
                                              : "Submit",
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
                            Question questions =
                                controller.questionsModel!.questions![value];
                            var audio = questions.questionAudio;
                            if (audio != null) {
                              audioService.play(questions.questionAudio!);
                            }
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

  onButtonTab(int index) {
    alertButtonMethod(context,
        titleText: isCorrect == 1 ? "Asnwer is correct" : "Asnwer is wrong",
        theme: Colors.black,
        childrenData: [
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomButton(
                  text: "OK",
                  isLong: true,
                  onTap: () {},
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 30),
                  borderColor: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  style: skranjiBold(
                      color: DynamicColors.buttonSecondaryColor, fontSize: 15),
                ),
              ],
            ),
          ),
        ]);
  }
}
