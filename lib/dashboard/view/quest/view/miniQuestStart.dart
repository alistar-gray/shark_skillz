import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/loader.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/view/ocean.dart';
import 'package:sharkSkills/dashboard/view/quest/view/miniQuestQA.dart';

import '../../../../Components/audioPlayer.dart';
import '../../../model/miniQuestModel.dart';

class MiniQuestStart extends StatelessWidget {
  MiniQuestStart({super.key});

  @override
  Widget build(BuildContext context) {
    print("in MiniQuestStart");
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GetBuilder<DashboardController>(builder: (controller) {
        if (controller.miniQuizModel == null) {
          return Center(
            child: LoaderClass(),
          );
        }

        return PageView.builder(
            controller: controller.pageController,
            itemCount: 1,
            scrollDirection: Axis.horizontal,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return QuizLesson(
                  stage: controller.miniQuizModel!.data!, index: index);
            });
      }),
    );
  }
}

class QuizLesson extends StatelessWidget {
  QuizLesson({super.key, required this.stage, required this.index});

  final MiniQuizDataModel stage;
  final int index;

  DashboardController controller = Get.find();
  final AudioPlayerService audioService = Get.find<AudioPlayerService>();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(initState: (crtl) {
      controller.indexed.value =
          // controller.miniQuizModel!.data![0].isLessonComplete == null ?
          //  0
          //   :
          0;
    }, builder: (controller) {
      if (controller.indexed.value == 0) {
        var audio = stage.miniQuizAudio;
        if (audio != null) {
          audioService.play(audio);
        }
      } else if (controller.indexed.value == 1) {
        audioService.stop();
        var audio = stage.questions![0].questionAudio;
        if (audio != null) {
          audioService.play(audio);
        }
      }
      return IndexedStack(
        index: controller.indexed.value,
        children: [
          QuizLessonData(
            stage: stage,
          ),
          MiniQuestQA(id: stage.stageId!, stage: stage, index: index)
        ],
      );
    });
  }
}

class QuizLessonData extends StatefulWidget {
  QuizLessonData({super.key, required this.stage});

  final MiniQuizDataModel stage;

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
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (_, result) {
          if (controller.indexed.value == 0) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Get.offNamed(Routes.dashboard);
            });
            // Get.offNamed(Routes.dashboard);
          }
        },
        child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              leadingWidth: 50,
              leading: Padding(
                padding: const EdgeInsets.only(left: 10, bottom: 5, top: 5),
                child: AppBarLeading(),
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
                          Text(
                            widget.stage.name!,
                            style: josefRegular(),
                          ),
                          SizedBox(
                            height: 10,
                          ),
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
                                  "Business Skills",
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
                          widget.stage.miniQuizAudio == null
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
                                                    widget
                                                        .stage.miniQuizAudio!);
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
                            onTap: () async {
                              controller.indexed.value = 1;
                              // await controller.miniQuestQA(
                              //     controller.miniQuizModel!.data!.oceanId!,
                              //     controller.miniQuizModel!.data!.stageId!);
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
