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
import 'package:sharkSkills/Components/loader.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/model/stagesData.dart';
import 'package:sharkSkills/dashboard/view/quest/view/questQA.dart';
import 'package:sharkSkills/intro/model/topicsModel.dart';

import '../../../../Components/CustomAlert.dart';
import '../../../../Components/Network/API.dart';
import '../../../../Components/audioPlayer.dart';
import '../../../model/miniQuestModel.dart';

class MiniQuestQA extends StatefulWidget {
  MiniQuestQA({
    super.key,
    required this.id,
    required this.stage,
    required this.index,
  });

  final int id;
  final int index;
  final MiniQuizDataModel stage;

  @override
  State<MiniQuestQA> createState() => _MiniQuestQAState();
}

class _MiniQuestQAState extends State<MiniQuestQA> {
  RxInt pageIndex = 0.obs;
  DashboardController controller = Get.find();
  final AudioPlayerService audioService = Get.find<AudioPlayerService>();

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
  void initState() {
    super.initState();
    // startTimer();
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
                    Get.put(AudioPlayerService(), permanent: true);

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
  bool isSubmitted = false;

  @override
  Widget build(BuildContext context) {
    print("in MiniQuestQA");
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
              controller.coinsDetect(controller.miniQuizModel!.data!.stageId!,
                  controller.miniQuizModel!.data!.oceanId!);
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
                                  showAlert();
                                },
                              )),
                          Flexible(
                              flex: 8,
                              child: Obx(() {
                                print(
                                    "page index is ${1 / (6 - (pageIndex.value + 1))}");
                                return LinearProgressIndicator(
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
                          return Scaffold(
                            backgroundColor: Colors.transparent,
                            body: Column(
                              children: [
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
                                          Expanded(flex: 2, child: Container()

                                              // CustomContainer(
                                              //   child: Padding(
                                              //     padding:
                                              //         const EdgeInsets.symmetric(
                                              //             horizontal: 5,
                                              //             vertical: 7),
                                              //     child:
                                              //
                                              //     Center(
                                              //       child: Obx(() {
                                              //         return Text(
                                              //           timerText(),
                                              //           style: skranjiRegular(
                                              //               fontSize: 16,
                                              //               color: DynamicColors
                                              //                   .buttonSecondaryColor),
                                              //         );
                                              //       }),
                                              //     ),
                                              //   ),
                                              // )

                                              )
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
                                    onTap: (isSubmitted == false)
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
          // if (pageIndex.value >= widget.stage.questions!.length - 1) {
          //   _timer?.cancel();
          //   int timeText = _counter.value;

          //   // if (widget.index >=
          //   //     controller.miniQuizModel!.data!
          //   //             .questions!.length -
          //   //         1) {
          //   controller.addQuestionAnswerMiniQuiz(oceanId!, answerId!,
          //       questionId!, lessonId!, widget.stage.stageId!);
          //   oceanId = null;
          //   answerId = null;
          //   questionId = null;
          //   lessonId = null;
          //   audioService.stop();
          //   // controller
          //   //     .completeLesson(
          //   //         widget.stage.oceanId!,
          //   //         widget.stage.id!,
          //   //         widget.stage.stageId!)
          //   //     .then((v) {
          //   // controller.getUserDetails();
          //   Get.offNamed(Routes.completeQuest, arguments: {
          //     "id": widget.stage.id,
          //     "timeText": timeText,
          //   });
          //   // });
          //   // } else {
          //   //   controller.pageController.nextPage(
          //   //       duration:
          //   //           Duration(milliseconds: 10),
          //   //       curve: Curves.linear);
          //   //   controller.addQuestionAnswerMiniQuiz(
          //   //       oceanId!,
          //   //       answerId!,
          //   //       questionId!,
          //   //       lessonId!,
          //   //       widget.stage.stageId!);
          //   //   oceanId = null;
          //   //   answerId = null;
          //   //   questionId = null;
          //   //   lessonId = null;
          //   //   controller.completeLesson(
          //   //       widget.stage.oceanId!,
          //   //       widget.stage.id!,
          //   //       widget.stage.stageId!);

          //   //   controller.indexed.value = 0;

          //   //   ///Todo
          //   // }
          // } else {
          //   if (answerId != null) {
          //     controller.addQuestionAnswerMiniQuiz(
          //         oceanId!,
          //         answerId!, //see here
          //         questionId!,
          //         lessonId!,
          //         widget.stage.stageId!);
          //     oceanId = null;
          //     answerId = null;
          //     questionId = null;
          //     lessonId = null;
          //     carouselIndex = carouselIndex + 1;
          //     audioService.stop();

          //     carouselController.nextPage(); // see here
          //   } else {
          //     audioService.stop();
          //     BotToast.showText(text: "Please select any answer");
          //   }
          //   Get.back();
          // }
          // audioService.stop();
        });
    Future.delayed(Duration(seconds: 3), () async {
      Get.back();
    });
  }

  onContinueButtonTap() {
    print("in onContinueButtonTap");

    int stageNumber = Api.singleton.sp.read("stage_number");

    // setState(() {

    isSubmitted = false;
    // });

    if (pageIndex.value >= widget.stage.questions!.length - 1) {
      print("on pressed - if");
      _timer?.cancel();
      int timeText = _counter.value;

      // if (widget.index >=
      //     controller.miniQuizModel!.data!
      //             .questions!.length -
      //         1) {

      controller.addQuestionAnswerMiniQuiz(
          oceanId!, answerId!, questionId!, lessonId!, widget.stage.stageId!);
      oceanId = null;
      answerId = null;
      questionId = null;
      lessonId = null;
      audioService.stop();

      Get.offNamed(Routes.completeQuest, arguments: {
        "id": widget.stage.id,
        "timeText": timeText,
      });
    } else {
      print("on pressed - else");
      if (answerId != null) {
        controller.addQuestionAnswerMiniQuiz(
            oceanId!,
            answerId!, //see here
            questionId!,
            lessonId!,
            widget.stage.stageId!);
        oceanId = null;
        answerId = null;
        questionId = null;
        lessonId = null;
        carouselIndex = carouselIndex + 1;
        audioService.stop();

        carouselController.nextPage(); // see here
      } else {
        audioService.stop();
        BotToast.showText(text: "Please select any answer");
      }
      // Get.back();
    }
    audioService.stop();
  }
}

// class QuestionAnswerList extends StatelessWidget {
//   QuestionAnswerList(
//       {super.key,
//       required this.questions,
//       required this.onTap,
//       this.lessonId,
//       this.isCorrect});
//   final Question questions;
//   final int? lessonId;
//   var isCorrect;
//   final Function(int a, int b, int c, int d, int isCorrect) onTap;
//   DashboardController controller = Get.find();
//   questionTextColor(value) {
//     switch (value) {
//       case "correct":
//         return DynamicColors.buttonSecondaryColor;

//       default:
//         return Colors.black;
//     }
//   }

//   questionPrimaryColor(value) {
//     switch (value) {
//       case "correct":
//         return DynamicColors.buttonPrimaryColor;

//       default:
//         return Colors.grey;
//     }
//   }

//   questionSecondaryColor(value) {
//     switch (value) {
//       case "correct":
//         return DynamicColors.buttonSecondaryColor;

//       default:
//         return Colors.grey;
//     }
//   }

//   questionColor(value) {
//     switch (value) {
//       case "correct":
//         return DynamicColors.buttonColor;

//       default:
//         return Colors.white;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//         shrinkWrap: true,
//         padding: EdgeInsets.zero,
//         physics: NeverScrollableScrollPhysics(),
//         itemCount: questions.answers!.length,
//         itemBuilder: (context, i) {
//           Answer answer = questions.answers![i];

//           return Padding(
//             padding: const EdgeInsets.only(bottom: 15),
//             child: Obx(() {
//               return CustomContainer(
//                 onTap: () {
//                   for (int i = 0; i < questions.answers!.length; i++) {
//                     questions.answers![i].isQuestionTrue!.value = "check";
//                   }

//                   answer.isQuestionTrue!.value = "correct";
//                   if (lessonId != null) {
//                     onTap.call(questions.oceanId!, answer.id!,
//                         answer.questionId!, lessonId!, answer.isCorrect!.value);
//                   } else {}
//                 },
//                 buttonSecondaryColor:
//                     questionPrimaryColor(answer.isQuestionTrue!.value),
//                 buttonPrimaryColor:
//                     questionSecondaryColor(answer.isQuestionTrue!.value),
//                 color: questionColor(answer.isQuestionTrue!.value),
//                 child: Padding(
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
//                   child: Text(
//                     answer.answer!,
//                     style: skranjiRegular(
//                       fontSize: 16,
//                       color: questionTextColor(answer.isQuestionTrue!.value),
//                     ),
//                   ),
//                 ),
//               );
//             }),
//           );
//         });
//   }
// }
