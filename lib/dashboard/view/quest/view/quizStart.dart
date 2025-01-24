import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
import 'package:sharkSkills/dashboard/view/ocean.dart';
import 'package:sharkSkills/dashboard/view/quest/view/questQA.dart';

import '../../../../Components/audioPlayer.dart';

class QuizStart extends StatelessWidget {
  QuizStart({super.key});

  // DashboardController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GetBuilder<DashboardController>(builder: (controller) {
        if (controller.stagesModel == null) {
          return Center(
            child: LoaderClass(),
          );
        }
        if (controller.stagesModel!.data!.isEmpty) {
          return Center(
            child: Text(
              "No data",
              style: TextStyle(color: Colors.white),
            ),
          );
        }
        return PageView.builder(
            controller: controller.pageController,
            itemCount: controller.stagesModel!.data!.length,
            scrollDirection: Axis.horizontal,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return QuizLesson(
                  stage: controller.stagesModel!.data![index], index: index);
            });
      }),
    );
  }
}

class QuizLesson extends StatelessWidget {
  QuizLesson({super.key, required this.stage, required this.index});

  final StagesModelData stage;
  final int index;

  DashboardController controller = Get.find();
  final AudioPlayerService audioService = Get.find<AudioPlayerService>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(initState: (crtl) async {
      controller.indexed.value = 0;

      // controller.stagesModel!.data![0].isLessonComplete == null ? 0 :
      // 1;
    }, builder: (controller) {
      //for auto play the "0th" question  audio
      if (controller.indexed.value == 0) {
        var audio = stage.lessonAudio;
        if (audio != null) {
          audioService.play(audio);
        }
      } else if (controller.indexed.value == 1) {
        audioService.stop();
        var audio = stage.questions![0].questionAudio;
        if (audio != null) {
          audioService.play(audio);
          audioService.playerState.value == PlayerState.playing;
        }
      }
      return IndexedStack(
        index: controller.indexed.value,
        children: [
          QuizLessonData(
            stage: stage,
          ),
          QuestQA(id: stage.stageId!, stage: stage, index: index),
        ],
      );
    });
  }
}

class QuizLessonData extends StatefulWidget {
  QuizLessonData({super.key, required this.stage});

  final StagesModelData stage;

  @override
  State<QuizLessonData> createState() => _QuizLessonDataState();
}

class _QuizLessonDataState extends State<QuizLessonData>
    with WidgetsBindingObserver {
  DashboardController controller = Get.find();

  final AudioPlayerService audioService = Get.find<AudioPlayerService>();
  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    super.initState();
  }

  // loadAudio() {
  //   audioService.play(widget.stage.lessonAudio!);
  //   print(audioService.playerState);
  // }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      audioService.pause(); // Stop or pause audio when app goes to background
    }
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
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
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
                    // Get.offNamedUntil(Routes.dashboard,
                    //     ModalRoute.withName(Routes.dashboard));
                    // controller.getAllStages(widget.id, widget.stage.oceanId!);
                    // Get.back();
                    Get.offNamedUntil(Routes.dashboard,
                        ModalRoute.withName(Routes.dashboard));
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

  @override
  Widget build(BuildContext context) {
    print("on quiz question page 1");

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
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (_, result) {
          if (controller.indexed.value == 0) {
            Get.offNamed(Routes.dashboard);
          }
        },
        child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              leadingWidth: Utils.width(context) * 0.5,
              leading: Padding(
                padding: const EdgeInsets.only(left: 10, bottom: 5, top: 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppBarLeading(
                      onTap: () {
                        print("stage id :: ${widget.stage.id}");
                        // controller.pageController.previousPage(
                        //     duration: Duration(seconds: 1), curve: Curves.ease); // will uncomment an update if need to go on previous QA
                        // Get.offNamedUntil(Routes.dashboard,
                        //     ModalRoute.withName(Routes.dashboard));

                        showAlert();
                      },
                    ),
                    AppBarLeadingToHome(
                      // padding: EdgeInsets.symmetric(horizontal: 20),
                      onTap: () {
                        print("stage id :: ${widget.stage.id}");
                        Get.offNamedUntil(Routes.dashboard,
                            ModalRoute.withName(Routes.dashboard));
                      },
                      child: Text("Go To HomePage",
                          style: josefRegular(fontSize: 14)),
                    )
                  ],
                ),
              ),
              backgroundColor: Colors.transparent,
              automaticallyImplyLeading: false,
              elevation: 20,
              actions: [
                CoinWidget(),
                SizedBox(
                  width: 10,
                )
              ],
            ),
            body: GetBuilder<DashboardController>(builder: (controller) {
              if (controller.stagesModel == null) {
                return Center(
                  child: LoaderClass(),
                );
              }

              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 20,
                          ),
                          // Text(
                          //   widget.stage.name!,
                          //   style: josefRegular(),
                          // ),
                          // SizedBox(
                          //   height: 10,
                          // ),
                          Text(
                            widget.stage.ocean!.name!,
                            style: josefRegular(),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SvgPicture.asset("assets/businessSkills.svg"),
                              SizedBox(
                                width: 10,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Text(
                                  widget.stage.name!,
                                  style: josefRegular(),
                                ),
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              SvgPicture.asset("assets/businessQuestion.svg"),
                              SizedBox(
                                width: 10,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Text(
                                  "${widget.stage.questions!.length} Question",
                                  style: josefRegular(),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          // Row(
                          //   children: [
                          //     SvgPicture.asset("assets/whiteWatch.svg"),
                          //     SizedBox(
                          //       width: 10,
                          //     ),
                          //     Padding(
                          //       padding: const EdgeInsets.only(top: 2),
                          //       child: Text(
                          //         "5 minutes",
                          //         style: josefRegular(),
                          //       ),
                          //     ),
                          //   ],
                          // ),
                        ],
                      ),
                    ),
                    Divider(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 20,
                          ),
                          Html(
                            data: widget.stage.description,
                            style: {
                              "p": Style(
                                // fontWeight: FontWeight.w400,
                                fontSize: FontSize.medium,
                                fontFamily: "josefRegular",
                                color: DynamicColors.whiteColor,
                              ),
                            },
                          ),
                          widget.stage.lessonAudio == null
                              ? SizedBox()
                              : Obx(() {
                                  return Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      CustomContainer(
                                        width: 50,
                                        child: Center(
                                            child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 5, vertical: 5),
                                          child: GestureDetector(
                                              onTap: () {
                                                audioService.togglePlayPause(
                                                    widget.stage.lessonAudio!);
                                              },
                                              child: Icon(
                                                size: 17,
                                                color: DynamicColors
                                                    .buttonSecondaryColor,
                                                audioService.playerState
                                                            .value ==
                                                        PlayerState.playing
                                                    ? Icons.pause
                                                    : Icons.play_arrow,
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
                                                    audioService.duration.value;
                                                if (durationValue ==
                                                    Duration.zero) return;
                                                final newPosition = value *
                                                    durationValue
                                                        .inMilliseconds;
                                                audioService.player!.seek(
                                                    Duration(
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
                                                  ? audioService.position.value
                                                          .inMilliseconds /
                                                      audioService.duration
                                                          .value.inMilliseconds
                                                  : 0.0,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  );
                                }),
                          SizedBox(
                            height: 20,
                          ),
                          Image.asset("assets/gifs/rotation.gif"),
                          SizedBox(
                            height: 30,
                          ),
                          CustomButton(
                            text: "Start",
                            isLong: true,
                            onTap: () {
                              controller.indexed.value = 1;
                              controller.update();
                            },
                            padding: EdgeInsets.symmetric(
                                vertical: 12, horizontal: 40),
                            borderColor: Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                            style: skranjiBold(
                                color: DynamicColors.buttonSecondaryColor,
                                fontSize: 15),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            })),
      ),
    );
  }
}
