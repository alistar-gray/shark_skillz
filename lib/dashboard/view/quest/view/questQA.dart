import 'dart:async';
import 'dart:developer';

import 'package:audioplayers/audioplayers.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/loader.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/model/stagesData.dart';
import 'package:sharkSkills/intro/model/topicsModel.dart';

import '../../../../Components/CustomAlert.dart';
import '../../../../Components/Network/API.dart';
import '../../../../Components/audioPlayer.dart';

class QuestQA extends StatefulWidget {
  QuestQA({
    super.key,
    required this.id,
    required this.stage,
    required this.index,
  });

  final int id;
  final int index;
  final StagesModelData stage;

  @override
  State<QuestQA> createState() => _QuestQAState();
}

class _QuestQAState extends State<QuestQA> {
  RxInt pageIndex = 0.obs;
  DashboardController controller = Get.find();
  final AudioPlayerService audioService = Get.find<AudioPlayerService>();
  @override
  void initState() {
    // print(widget.index);
    // Question questions = widget.stage.questions![0];
    // audioService.togglePlayPause(questions.questionAudio!);
    super.initState();
  }

  final RxInt _counter = 0.obs;
  Timer? _timer;
  final CarouselSliderController carouselController =
      CarouselSliderController();

  void startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      _counter.value++;
      timerText(); // Call timerText function after decrementing counter
    });
  }

  String timerText() {
    int minutes = _counter.value ~/ 60;
    int seconds = _counter.value % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    audioService.stop();

    super.dispose();
  }

  showAlert() {
    Alert(
      onWillPopActive: true,
      context: context,
      title:
          "Your coins will be lost if you go back without answering question!! Do you still want to go back?",
      closeIcon: SizedBox.shrink(),
      content: Column(
        children: [
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [
                CustomContainer(
                  color: DynamicColors.accentColor,
                  buttonSecondaryColor: DynamicColors.accentColor,
                  buttonPrimaryColor: DynamicColors.accentColor,
                  onTap: () {
                    Get.back();
                  },
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 30),
                  borderColor: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  child: Text(
                    "Cancel",
                    style:
                        skranjiBold(color: DynamicColors.black, fontSize: 15),
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                CustomButton(
                  text: "Go Back",
                  isLong: true,
                  onTap: () {
                    Get.offNamedUntil(Routes.dashboard,
                        ModalRoute.withName(Routes.dashboard));
                    controller.getAllStages(widget.id, widget.stage.oceanId!);
                    Get.back();
                  },
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                  borderColor: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  style: skranjiBold(
                      color: DynamicColors.buttonSecondaryColor, fontSize: 15),
                ),
              ],
            ),
          ),
        ],
      ),
      style: AlertStyle(
          titleStyle:
              josefRegular(color: Colors.black, fontWeight: FontWeight.w200),
          backgroundColor: DynamicColors.whiteColor,
          animationDuration: Duration(milliseconds: 400),
          animationType: AnimationType.fromTop,
          alertAlignment: Alignment.center,
          isButtonVisible: false,
          isOverlayTapDismiss: false),
    ).show();
  }

  int? oceanId;
  int? answerId;

  int? questionId;
  int? lessonId;
  int? isCorrect;
  int carouselIndex = 0;
  bool isSubmitted = false; //added after
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, value) {
        if (controller.indexed.value == 1) {
          showAlert();
        }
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
            body: GetBuilder<DashboardController>(initState: (a) {
              // print("coins detect from here");
              // print("ocean id :: ${controller.stagesModel!.data![0].oceanId}");
              // print("stage id :: ${controller.stagesModel!.data![0].stageId!}");

              // controller.coinsDetect(controller.stagesModel!.data![0].stageId!,
              //     controller.stagesModel!.data![0].oceanId!);
            }, builder: (controller) {
              if (controller.stagesModel == null) {
                return Center(
                  child: LoaderClass(),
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
                                  WidgetsBinding.instance
                                      .addPostFrameCallback((_) {
                                    showAlert();
                                  });
                                },
                              )),
                          Flexible(
                              flex: 8,
                              child: Obx(() {
                                // print(
                                //     "page index is ${1 / (6 - (pageIndex.value + 1))}");
                                print(
                                    "errrrr :: ${widget.stage.questions!.length}");

                                return

                                    // LinearProgressIndicator(
                                    //   value: (pageIndex.value) *
                                    //       (1 /
                                    //           (widget.stage.questions?.length ??
                                    //               0)),
                                    //   // value: 2,
                                    //   color: DynamicColors.buttonSecondaryColor,
                                    //   minHeight: 25,
                                    //   borderRadius: BorderRadius.circular(15),
                                    // );

                                    LinearProgressIndicator(
                                  value: (pageIndex.value) *
                                      (1 / widget.stage.questions!.length),
                                  color: DynamicColors.buttonSecondaryColor,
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
                        itemCount: widget.stage.questions!.length,
                        itemBuilder: (BuildContext context, int index,
                            int pageViewIndex) {
                          Question questions = widget.stage.questions![index];

                          return SizedBox(
                            // backgroundColor: Colors.transparent,
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            width: Utils.width(context) * 0.7,
                                            child: Text(
                                              questions.question!,
                                              style:
                                                  skranjiRegular(fontSize: 16),
                                            ),
                                          ),
                                          GestureDetector(
                                            behavior:
                                                HitTestBehavior.translucent,
                                            onTap: () {
                                              controller.indexed.value = 0;
                                              controller.update();
                                            },
                                            child: Container(
                                              height:
                                                  Utils.height(context) * 0.05,
                                              width:
                                                  Utils.height(context) * 0.1,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                  gradient: LinearGradient(
                                                    colors: [
                                                      DynamicColors
                                                          .buttonPrimaryColor,
                                                      DynamicColors
                                                          .buttonSecondaryColor,
                                                    ],
                                                    begin: Alignment.topCenter,
                                                    end: Alignment.bottomCenter,
                                                  )),
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 2,
                                                    left: 2,
                                                    right: 2,
                                                    bottom: 4),
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                      color: DynamicColors
                                                          .buttonColor,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5)),
                                                  child: Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 3),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceAround,
                                                        children: [
                                                          Icon(
                                                            Icons
                                                                .arrow_back_ios_new_sharp,
                                                            color: DynamicColors
                                                                .buttonSecondaryColor,
                                                            size: 18,
                                                          ),
                                                          SizedBox(
                                                            width: Utils.height(
                                                                    context) *
                                                                0.05,
                                                            child: Text(
                                                              "Back to Lesson",
                                                              style:
                                                                  skranjiRegular(
                                                                      fontSize:
                                                                          10),
                                                            ),
                                                          ),
                                                        ],
                                                      )
                                                      // Icon(
                                                      //   Icons
                                                      //       .arrow_back_ios_new_sharp,
                                                      //   color: DynamicColors
                                                      //       .buttonSecondaryColor,
                                                      // ),
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ),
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
                                          lessonId: widget.stage.id!,
                                          isSubmitted: isSubmitted,
                                          selectedAnswerId: answerId,
                                          onTap: (oId, aId, qId, lId, isCor) {
                                            oceanId = oId;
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
                                    onTap:
                                        // onButtonTab,
                                        (isSubmitted == false)
                                            ? onButtonTab
                                            : onContinueButtonTap,
                                    width: Utils.width(context),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 15),
                                      child: Center(
                                        child: Text(
                                          (isSubmitted == false)
                                              ? "Submit"
                                              : "Continue",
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
                            //for auto play next question audio

                            Question questions = widget.stage.questions![value];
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

  onButtonTab() {
    print("in onButtonTab");
    int stageNumber = Api.singleton.sp.read("stage_number");

    if (answerId == null) {
      BotToast.showText(text: "Please select any answer");
      return;
    } else {
      setState(() {
        isSubmitted = true;
      });
    }

    animationsAlert(
        stageId: stageNumber,
        fromStage: true,
        answerId: answerId,
        context: context,
        isCorrect: isCorrect == 1 ? true : false,
        onPressed: () {
          // print("in on pressed");
          // if (pageIndex.value >= widget.stage.questions!.length - 1) {
          //   _timer?.cancel();

          //   if (widget.index >= controller.stagesModel!.data!.length - 1) {
          //     controller.addQuestionAnswer(oceanId!, answerId!, questionId!,
          //         lessonId!, widget.stage.stageId!);
          //     oceanId = null;
          //     answerId = null;
          //     questionId = null;
          //     lessonId = null;
          //     controller
          //         .completeLesson(widget.stage.oceanId!, widget.stage.id!,
          //             widget.stage.stageId!)
          //         .then((v) {
          //       controller.getUserDetails();
          //       controller.getMiniQuiz(
          //           widget.stage.stageId!, widget.stage.oceanId!);
          //       audioService.stop();
          //       Get.offNamed(
          //         Routes.miniQuizStart,
          //       );
          //     });

          //     print("in on pressed - child if");
          //   } else {
          //     controller.pageController.nextPage(
          //         duration: Duration(milliseconds: 10), curve: Curves.linear);
          //     controller.addQuestionAnswer(oceanId!, answerId!, questionId!,
          //         lessonId!, widget.stage.stageId!);
          //     oceanId = null;
          //     answerId = null;
          //     questionId = null;
          //     lessonId = null;
          //     controller.completeLesson(widget.stage.oceanId!, widget.stage.id!,
          //         widget.stage.stageId!);
          //     audioService.stop();
          //     controller.indexed.value = 0;

          //     print("in on pressed - child else");

          //     ///Todo
          //   }
          // } else {
          //   if (answerId != null) {
          //     controller.addQuestionAnswer(oceanId!, answerId!, questionId!,
          //         lessonId!, widget.stage.stageId!);
          //     oceanId = null;
          //     answerId = null;
          //     questionId = null;
          //     lessonId = null;
          //     audioService.stop();
          //     carouselIndex = carouselIndex + 1;
          //     carouselController.nextPage(); //see here
          //   } else {
          //     BotToast.showText(text: "Please select any answer");
          //   }
          //   print("in on pressed - else");
          // }
          // audioService.stop();
          // Get.back();
        });

    Future.delayed(Duration(seconds: 2), () async {
      Get.back();
    });
  }

  onContinueButtonTap() {
    print("in onContinueButtonTap");
    // int stageNumber = Api.singleton.sp.read("stage_number");

    // setState(() {
    isSubmitted = false;
    // });

    print("in on pressed");
    if (pageIndex.value >= widget.stage.questions!.length - 1) {
      _timer?.cancel();

      if (widget.index >= controller.stagesModel!.data!.length - 1) {
        controller.addQuestionAnswer(
            oceanId!, answerId!, questionId!, lessonId!, widget.stage.stageId!);
        oceanId = null;
        answerId = null;
        questionId = null;
        lessonId = null;
        controller
            .completeLesson(
                widget.stage.oceanId!, widget.stage.id!, widget.stage.stageId!)
            .then((v) {
          controller.getUserDetails();
          controller.getMiniQuiz(widget.stage.stageId!, widget.stage.oceanId!);
          audioService.stop();
          Get.offNamed(
            Routes.miniQuizStart,
          );
        });

        print("in on pressed - child if");
      } else {
        controller.pageController.nextPage(
            duration: Duration(milliseconds: 10), curve: Curves.linear);
        controller.addQuestionAnswer(
            oceanId!, answerId!, questionId!, lessonId!, widget.stage.stageId!);
        oceanId = null;
        answerId = null;
        questionId = null;
        lessonId = null;
        controller.completeLesson(
            widget.stage.oceanId!, widget.stage.id!, widget.stage.stageId!);
        audioService.stop();
        controller.indexed.value = 0;

        print("in on pressed - child else");

        ///Todo
      }
    } else {
      if (answerId != null) {
        controller.addQuestionAnswer(
            oceanId!, answerId!, questionId!, lessonId!, widget.stage.stageId!);
        oceanId = null;
        answerId = null;
        questionId = null;
        lessonId = null;
        audioService.stop();
        carouselIndex = carouselIndex + 1;

        carouselController.nextPage(); //see here
      } else {
        BotToast.showText(text: "Please select any answer");
      }
      print("in on pressed - else");
    }
    audioService.stop();
    // Get.back();
  }
}

class QuestionAnswerList extends StatelessWidget {
  QuestionAnswerList(
      {super.key,
      required this.questions,
      required this.onTap,
      required this.isSubmitted,
      this.selectedAnswerId,
      this.lessonId,
      this.isCorrect});
  final Question questions;
  final int? lessonId;
  bool isSubmitted;
  int? selectedAnswerId;
  // ignore: prefer_typing_uninitialized_variables
  var isCorrect;
  final Function(int a, int b, int c, int d, int isCorrect) onTap;
  DashboardController controller = Get.find();
  questionTextColor(value) {
    switch (value) {
      case "correct":
        return DynamicColors.buttonSecondaryColor;

      default:
        return Colors.black;
    }
  }

  questionPrimaryColor(value) {
    switch (value) {
      case "correct":
        return DynamicColors.buttonPrimaryColor;

      default:
        return Colors.grey;
    }
  }

  questionSecondaryColor(value) {
    switch (value) {
      case "correct":
        return DynamicColors.buttonSecondaryColor;

      default:
        return Colors.grey;
    }
  }

  questionColor(value) {
    switch (value) {
      case "correct":
        return DynamicColors.buttonColor;

      default:
        return Colors.white;
    }
  }

  @override
  Widget build(BuildContext context) {
    print("in QuestionAnswerList :: ${isCorrect}");
    return ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        physics: NeverScrollableScrollPhysics(),
        itemCount: questions.answers!.length,
        itemBuilder: (context, i) {
          Answer answer = questions.answers![i];
          return Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: Obx(() {
              return CustomContainer(
                onTap: (isSubmitted)
                    ? () {}
                    : () {
                        for (int i = 0; i < questions.answers!.length; i++) {
                          questions.answers![i].isQuestionTrue!.value = "check";
                        }

                        answer.isQuestionTrue!.value = "correct";

                        if (lessonId != null) {
                          onTap.call(
                            questions.oceanId!,
                            answer.id!,
                            answer.questionId!,
                            lessonId!,
                            answer.isCorrect!.value,
                          );
                          print("onTap Call :: ${answer.id!}");
                          print("is correct :: ${answer.isCorrect!}");
                        } else {}
                      },
                buttonSecondaryColor:
                    (answer.isCorrect?.value == 1 && isSubmitted == true)
                        ? questionPrimaryColor("correct")
                        : questionPrimaryColor(answer.isQuestionTrue!.value),
                buttonPrimaryColor:
                    (answer.isCorrect?.value == 1 && isSubmitted == true)
                        ? questionSecondaryColor("correct")
                        : questionSecondaryColor(answer.isQuestionTrue!.value),
                color: (isSubmitted == true &&
                        (answer.id == selectedAnswerId ||
                            answer.id != selectedAnswerId) &&
                        answer.isCorrect?.value == 1)
                    ? Colors.lightGreen
                    : (isSubmitted == true &&
                            // answer.id == selectedAnswerId &&
                            answer.isCorrect?.value != 1)
                        ? Colors.red
                        :
                        // Colors.amber,
                        questionColor(answer.isQuestionTrue!.value),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                  child: Text(
                    answer.answer!,
                    style: skranjiRegular(
                      fontSize: 16,
                      color: questionTextColor(answer.isQuestionTrue!.value),
                    ),
                  ),
                ),
              );
            }),
          );
        });
  }
}
