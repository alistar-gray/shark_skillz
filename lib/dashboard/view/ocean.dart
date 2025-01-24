import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/CustomAlert.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/customPaint.dart';
import 'package:sharkSkills/Components/loader.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/main.dart';
import '../../Components/audioPlayer.dart';
import '../badge/badgePopupWidget.dart';
import 'dart:developer';

class OceanScreen extends StatefulWidget {
  OceanScreen({super.key});

  @override
  State<OceanScreen> createState() => _OceanScreenState();
}

class _OceanScreenState extends State<OceanScreen>
    with RouteAware, WidgetsBindingObserver {
  DashboardController controller = Get.find();

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    setState(() {
      controller.oceanState = state;
    });

    if (controller.oceanState == AppLifecycleState.inactive ||
        controller.oceanState == AppLifecycleState.paused) {
      controller.pauseOceanSound();
    } else {
      controller.resumeOceanSound();
    }
  }

  @override
  void initState() {
    // Create the audio player.
    controller.audioPlayer = AudioPlayer();

    // Set the release mode to keep the source after playback has completed.
    controller.audioPlayer?.setReleaseMode(ReleaseMode.loop);

    // controller.audioPlayer?.onPlayerComplete.listen((ae) {
    //   print("ocean audio completed");
    //   controller.playOceanSound();
    // });

    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      print("audio player state :: ${controller.audioPlayer?.state}");
      controller.playOceanSound();
      print("audio player state :: ${controller.audioPlayer?.state}");
    });
    log("in ocean init");
    super.initState();
  }

  @override
  void dispose() {
    print("IN DISPOSE");
    controller.audioPlayer?.dispose();
    routeObserver.unsubscribe(this);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // @override
  // void deactivate() {
  //   controller.audioPlayer?.dispose();
  //   super.deactivate();
  // }

  @override
  void didChangeDependencies() {
    print('didChange');
    routeObserver.subscribe(this, ModalRoute.of(context)!);
    super.didChangeDependencies();
  }

  @override
  void didPush() {
    // Route was pushed onto navigator and is now the topmost route.
    print('didPush');
  }

  @override
  void didPopNext() {
    // Covering route was popped off the navigator.
    controller.manageOceanBackgroundSound();
    print('didPopNext');
  }

  @override
  Widget build(BuildContext context) {
    print("ocean state :: ${controller.oceanState}");
    return GetBuilder<DashboardController>(builder: (controller) {
      if (controller.oceansStagesModel == null) {
        return Center(
          child: LoaderClass(),
        );
      }
      return SingleChildScrollView(
        child: Column(
          children: [
            // SizedBox(
            //   height: 100,
            // ),
            // TextButton(
            //     onPressed: () async {
            //       await Get.dialog(
            //         BadgePopup(
            //           img:
            //               "https://sharkskillz-backend.gologonow.app/badges/color/challenger-seeker-unlocked.png",
            //           title: "badge.goalName!",
            //         ),
            //         barrierColor: Colors.transparent, // Avoid black screen
            //         barrierDismissib le: false, // Prevent outside touch dismiss
            //         transitionDuration:
            //             const Duration(milliseconds: 300), // Smooth animation
            //       );
            //       await Get.dialog(
            //         BadgePopup(
            //           img:
            //               "https://sharkskillz-backend.gologonow.app/badges/color/challenger-seeker-unlocked.png",
            //           title: "2",
            //         ),
            //         barrierColor: Colors.transparent, // Avoid black screen
            //         barrierDismissible: false, // Prevent outside touch dismiss
            //         transitionDuration:
            //             const Duration(milliseconds: 300), // Smooth animation
            //       );
            //       await Get.dialog(
            //         BadgePopup(
            //           img:
            //               "https://sharkskillz-backend.gologonow.app/badges/color/challenger-seeker-unlocked.png",
            //           title: "2",
            //         ),
            //         barrierColor: Colors.transparent, // Avoid black screen
            //         barrierDismissible: false, // Prevent outside touch dismiss
            //         transitionDuration:
            //             const Duration(milliseconds: 300), // Smooth animation
            //       );
            //     },
            //     child: Icon(Icons.ads_click_rounded)),
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 10, right: 10, top: kToolbarHeight),
                child: controller.oceansModel == null
                    ? SizedBox.shrink()
                    : GestureDetector(
                        onTap: () async {
                          // if (Api.singleton.sp.read("guest") == true) {
                          //   Future.delayed(Duration(microseconds: 100), () {
                          //     notAvailableFeature(context, onTap: () {
                          //       Get.back();
                          //       Get.back();
                          //     });
                          //   });
                          // }
                          Get.toNamed(Routes.courses);
                          // await controller.pauseOceanSound();
                        },
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(3),
                              ),
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      controller.oceansModel!.data!.isEmpty
                                          ? ""
                                          : getOceanName(),
                                      style: skranjiRegular(
                                          color: DynamicColors.buttonColor,
                                          fontSize: 15),
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Icon(
                                      Icons.keyboard_arrow_down_sharp,
                                      color: DynamicColors.buttonColor,
                                    )
                                  ],
                                ),
                              ),
                            ),
                            Spacer(),
                            CoinWidget(),
                          ],
                        ),
                      ),
              ),
            ),

            SizedBox(
              height: 40,
            ),

            ///Top Lock Circle
            // Column(
            //   children: [
            //     Align(
            //         alignment: Alignment(0.1, 0),
            //         child: svg.SvgPicture.asset("assets/stage.svg")),
            //     SizedBox(
            //       height: 40,
            //     ),
            //     Stack(
            //       alignment: Alignment(0.3, -1.5),
            //       children: [
            //         ///Top Border Curved Line
            //
            //         Align(
            //             alignment: Alignment(-0.5, -0.2),
            //             child: svg.SvgPicture.asset(
            //                 "assets/bottom/topDotted.svg")),
            //
            //         Align(
            //           alignment: Alignment(0.3, -0.6),
            //           child: SizedBox(
            //             width: 100,
            //             height: 80,
            //             child: Stack(
            //               children: [
            //                 Container(
            //                   height: 70,
            //                   width: 70,
            //                   decoration: BoxDecoration(
            //                       shape: BoxShape.circle,
            //                       color: DynamicColors.buttonSecondaryColor),
            //                   child: Container(
            //                     margin: EdgeInsets.only(
            //                         top: 1, bottom: 2, right: 3),
            //                     decoration: BoxDecoration(
            //                         shape: BoxShape.circle,
            //                         color: DynamicColors.buttonColor,
            //                         image: DecorationImage(fit: BoxFit.cover,
            //                             image: Svg("assets/lock.svg"))),
            //                   ),
            //                 ),
            //                 Align(
            //                     alignment: Alignment(1, -5),
            //                     child:
            //                         svg.SvgPicture.asset("assets/topStar.svg")),
            //               ],
            //             ),
            //           ),
            //         ),
            //       ],
            //     ),
            //   ],
            // ),

            SizedBox(
                width: Utils.width(context) > 410
                    ? 410
                    : Utils.width(context) < 410 && Utils.width(context) > 390
                        ? 400
                        : 410,
                child: Center(child: OceansList())),
          ],
        ),
      );
    });
  }

  String getOceanName() {
    for (int i = 0; i < controller.oceansModel!.data!.length; i++) {
      if (controller.oceansModel!.data![i].isSelected!.value == true) {
        return controller.oceansModel!.data![i].name!;
      } else {
        continue;
      }
    }
    return "";
  }
}

class OceansList extends StatelessWidget {
  OceansList({
    super.key,
  });

  DashboardController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(

        ///if length is 11
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: controller.oceansStagesModel!.data!.length.isEven
            ? controller.oceansStagesModel!.data!.length ~/ 2
            : (controller.oceansStagesModel!.data!.length / 2)
                .toDouble()
                .ceil(),
        itemBuilder: (context, i) {
          int j = (i - 1) + (i + 1);
          int index = i == 0 ? 0 : j;
          int jIndex = index + 1;

          return Column(
            children: [
              Stack(
                alignment: Alignment(0.3, -1.5),
                children: [
                  ///Top Border Curved Line
                  Align(
                      alignment: Alignment(
                          Utils.width(context) > 360 &&
                                  Utils.width(context) < 400
                              ? -0.4
                              : Utils.width(context) > 400
                                  ? -0.1
                                  : -0.5,
                          -0.3),
                      child: Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: svg.SvgPicture.asset(
                          "assets/bottom/topDotted.svg",
                          colorFilter: ColorFilter.mode(
                              index >=
                                      controller
                                              .oceansStagesModel!.data!.length -
                                          1
                                  ? Colors.transparent
                                  : controller.oceansStagesModel!.data![index]
                                              .isCompleted ==
                                          true
                                      ? DynamicColors.buttonSecondaryColor
                                      : Colors.white,
                              BlendMode.srcIn),
                        ),
                      )),

                  Align(
                    alignment: Alignment(0.3, -0.6),
                    child: Tooltip(
                      preferBelow: false,
                      verticalOffset: 20,
                      margin: EdgeInsets.only(bottom: 5, right: 20),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.transparent),
                      richMessage: WidgetSpan(
                          alignment: PlaceholderAlignment.baseline,
                          baseline: TextBaseline.alphabetic,
                          child: SizedBox(
                            width: 90,
                            child: Stack(
                              children: [
                                svg.SvgPicture.asset("assets/stage.svg"),
                                Align(
                                  alignment: Alignment.center,
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 7),
                                    child: Text(
                                      "Stage ${controller.oceansStagesModel!.data![index].stageNumber}",
                                      style: skranjiRegular(),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          )),
                      triggerMode: TooltipTriggerMode.longPress,
                      child: GestureDetector(
                        onTap: () async {
                          if (controller
                                  .oceansStagesModel!.data![index].isActive ==
                              true) {
                            // if (Api.singleton.sp.read("guest") == true) {
                            //   Future.delayed(Duration(microseconds: 100), () {
                            //     notAvailableFeature(context, onTap: () {
                            //       Get.back();
                            //       Get.back();
                            //     });
                            //   });
                            // }
                            int stageNumber = controller
                                .oceansStagesModel!.data![index].stageNumber!;
                            Api.singleton.sp.write("stage_number",
                                stageNumber); //for showing animations on questions by id
                            Get.toNamed(Routes.beforeQuizStart, arguments: {
                              "stageId":
                                  controller.oceansStagesModel!.data![index].id,
                              "oceanId": controller
                                  .oceansStagesModel!.data![index].oceanId,
                            });
                            print("on tap circle");
                            await controller.pauseOceanSound();
                          }
                        },
                        child: SizedBox(
                          width: 100,
                          height: 80,
                          child: Stack(
                            children: [
                              Align(
                                alignment: Alignment.bottomLeft,
                                child: Container(
                                  height: 70,
                                  width: 70,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: controller
                                                      .oceansStagesModel!
                                                      .data![index]
                                                      .isNextStage ==
                                                  true ||
                                              controller.oceansStagesModel!
                                                      .data![index].isActive ==
                                                  true
                                          ? DynamicColors.buttonSecondaryColor
                                          : DynamicColors.customRedLight),
                                  child: Container(
                                    margin: EdgeInsets.only(
                                        top: 1, bottom: 2, right: 3),
                                    decoration: controller.oceansStagesModel!
                                                .data![index].isActive ==
                                            true
                                        ? BoxDecoration(
                                            color: DynamicColors.buttonColor,
                                            shape: BoxShape.circle)
                                        : BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: controller
                                                        .oceansStagesModel!
                                                        .data![index]
                                                        .isNextStage ==
                                                    true
                                                ? DynamicColors.buttonColor
                                                : DynamicColors.customRed,
                                            image: DecorationImage(
                                                image: Svg(
                                              controller
                                                          .oceansStagesModel!
                                                          .data![index]
                                                          .isNextStage ==
                                                      true
                                                  ? "assets/lock.svg"
                                                  : "assets/lockWhite.svg",
                                            ))),
                                    child: controller.oceansStagesModel!
                                                .data![index].isActive ==
                                            false
                                        ? SizedBox.shrink()
                                        : Center(
                                            child: Text(
                                              controller.oceansStagesModel!
                                                  .data![index].stageNumber
                                                  .toString(),
                                              style: skranjiRegular(
                                                  color: DynamicColors
                                                      .buttonSecondaryColor),
                                            ),
                                          ),
                                  ),
                                ),
                              ),
                              index == 0
                                  ? Align(
                                      alignment: Alignment(1, -10),
                                      child: CustomPaint(
                                        size: Size(33, 77),
                                        painter: controller.oceansStagesModel!
                                                    .data![index].userStars ==
                                                null
                                            ? TopStar(
                                                firstStar: null,
                                                secondStar: null,
                                                thirdStar: null,
                                              )
                                            : TopStar(
                                                firstStar: int.parse(controller
                                                            .oceansStagesModel!
                                                            .data![index]
                                                            .userStars!
                                                            .stars!
                                                            .toString()) >=
                                                        3
                                                    ? DynamicColors
                                                        .buttonSecondaryColor
                                                    : null,
                                                secondStar: int.parse(controller
                                                            .oceansStagesModel!
                                                            .data![index]
                                                            .userStars!
                                                            .stars!
                                                            .toString()) >=
                                                        2
                                                    ? DynamicColors
                                                        .buttonSecondaryColor
                                                    : null,
                                                thirdStar: int.parse(controller
                                                            .oceansStagesModel!
                                                            .data![index]
                                                            .userStars!
                                                            .stars!
                                                            .toString()) >=
                                                        1
                                                    ? DynamicColors
                                                        .buttonSecondaryColor
                                                    : null,
                                              ),
                                      ))
                                  : Align(
                                      alignment: Alignment(-2.2, -10),
                                      child: CustomPaint(
                                        size: Size(33, 77),
                                        painter: controller.oceansStagesModel!
                                                    .data![index].userStars ==
                                                null
                                            ? ThirdStar(
                                                firstStar: null,
                                                secondStar: null,
                                                thirdStar: null,
                                              )
                                            : ThirdStar(
                                                firstStar: controller
                                                            .oceansStagesModel!
                                                            .data![index]
                                                            .userStars!
                                                            .stars! >=
                                                        1
                                                    ? DynamicColors
                                                        .buttonSecondaryColor
                                                    : null,
                                                secondStar: int.parse(controller
                                                            .oceansStagesModel!
                                                            .data![index]
                                                            .userStars!
                                                            .stars!
                                                            .toString()) >=
                                                        2
                                                    ? DynamicColors
                                                        .buttonSecondaryColor
                                                    : null,
                                                thirdStar: int.parse(controller
                                                            .oceansStagesModel!
                                                            .data![index]
                                                            .userStars!
                                                            .stars!
                                                            .toString()) >=
                                                        3
                                                    ? DynamicColors
                                                        .buttonSecondaryColor
                                                    : null,
                                              ),
                                      ))
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              jIndex >= controller.oceansStagesModel!.data!.length
                  ? SizedBox.shrink()
                  : Stack(
                      children: [
                        ///Bottom Border Curved Line
                        Align(
                            alignment: Alignment(0.9, 0.5),
                            child: Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: svg.SvgPicture.asset(
                                "assets/bottom/bottomDottedNew.svg",
                                colorFilter: ColorFilter.mode(
                                    jIndex >=
                                            controller.oceansStagesModel!.data!
                                                    .length -
                                                1
                                        ? Colors.transparent
                                        : controller
                                                    .oceansStagesModel!
                                                    .data![jIndex]
                                                    .isCompleted ==
                                                true
                                            ? DynamicColors.buttonSecondaryColor
                                            : Colors.white,
                                    BlendMode.srcIn),
                              ),
                            )),

                        Align(
                          alignment: Alignment(0.9, -0.2),
                          child: TooltipVisibility(
                            visible: true,
                            child: Tooltip(
                              preferBelow: false,
                              verticalOffset: 20,
                              margin: EdgeInsets.only(bottom: 10, right: 0),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.transparent),
                              richMessage: WidgetSpan(
                                  alignment: PlaceholderAlignment.baseline,
                                  baseline: TextBaseline.alphabetic,
                                  child: SizedBox(
                                    width: 90,
                                    child: Stack(
                                      children: [
                                        svg.SvgPicture.asset(
                                            "assets/stage.svg"),
                                        Align(
                                          alignment: Alignment.center,
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.only(top: 7),
                                            child: Text(
                                              "Stage ${controller.oceansStagesModel!.data![jIndex].stageNumber}",
                                              style: skranjiRegular(),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  )),
                              triggerMode: TooltipTriggerMode.longPress,
                              child: GestureDetector(
                                onTap: () async {
                                  if (controller.oceansStagesModel!
                                          .data![jIndex].isActive ==
                                      true) {
                                    if (Api.singleton.sp.read("guest") ==
                                        true) {
                                      // Future.delayed(
                                      //     Duration(microseconds: 100), () {
                                      //   notAvailableFeature(context, onTap: () {
                                      //     Get.back();
                                      //     Get.back();
                                      //   });
                                      // });
                                    }
                                    int stageNumber = controller
                                        .oceansStagesModel!
                                        .data![jIndex]
                                        .stageNumber!;
                                    Api.singleton.sp.write("stage_number",
                                        stageNumber); //for showing animations on questions by id
                                    Get.toNamed(Routes.beforeQuizStart,
                                        arguments: {
                                          "stageId": controller
                                              .oceansStagesModel!
                                              .data![jIndex]
                                              .id,
                                          "oceanId": controller
                                              .oceansStagesModel!
                                              .data![jIndex]
                                              .oceanId,
                                        });
                                    print("on tap circle");
                                    await controller.pauseOceanSound();
                                  }
                                },
                                child: SizedBox(
                                  width: 100,
                                  height: 80,
                                  child: Stack(
                                    children: [
                                      Container(
                                        height: 70,
                                        width: 70,
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: controller
                                                            .oceansStagesModel!
                                                            .data![jIndex]
                                                            .isNextStage ==
                                                        true ||
                                                    controller
                                                            .oceansStagesModel!
                                                            .data![jIndex]
                                                            .isActive ==
                                                        true
                                                ? DynamicColors
                                                    .buttonSecondaryColor
                                                : DynamicColors.customRedLight),
                                        child: Container(
                                          margin: EdgeInsets.only(
                                              top: 1, bottom: 2, right: 3),
                                          decoration: controller
                                                      .oceansStagesModel!
                                                      .data![jIndex]
                                                      .isActive ==
                                                  true
                                              ? BoxDecoration(
                                                  color:
                                                      DynamicColors.buttonColor,
                                                  shape: BoxShape.circle)
                                              : BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: controller
                                                              .oceansStagesModel!
                                                              .data![jIndex]
                                                              .isNextStage ==
                                                          true
                                                      ? DynamicColors
                                                          .buttonColor
                                                      : DynamicColors.customRed,
                                                  image: DecorationImage(
                                                      image: Svg(
                                                    controller
                                                                .oceansStagesModel!
                                                                .data![jIndex]
                                                                .isNextStage ==
                                                            true
                                                        ? "assets/lock.svg"
                                                        : "assets/lockWhite.svg",
                                                  ))),
                                          child: controller.oceansStagesModel!
                                                      .data![jIndex].isActive ==
                                                  false
                                              ? SizedBox.shrink()
                                              : Center(
                                                  child: Text(
                                                    controller
                                                        .oceansStagesModel!
                                                        .data![jIndex]
                                                        .stageNumber
                                                        .toString(),
                                                    style: skranjiRegular(
                                                        color: DynamicColors
                                                            .buttonSecondaryColor),
                                                  ),
                                                ),
                                        ),
                                      ),
                                      Align(
                                          alignment: Alignment(1, -8),
                                          child: CustomPaint(
                                            size: Size(45, 74),
                                            painter: controller
                                                        .oceansStagesModel!
                                                        .data![jIndex]
                                                        .isStageComplete ==
                                                    null
                                                ? SecondStar(
                                                    firstStar: null,
                                                    secondStar: null,
                                                    thirdStar: null,
                                                  )
                                                : SecondStar(
                                                    firstStar: int.parse(controller
                                                                .oceansStagesModel!
                                                                .data![jIndex]
                                                                .isStageComplete!
                                                                .stars!) >=
                                                            3
                                                        ? DynamicColors
                                                            .buttonSecondaryColor
                                                        : null,
                                                    secondStar: int.parse(controller
                                                                .oceansStagesModel!
                                                                .data![jIndex]
                                                                .isStageComplete!
                                                                .stars!) >=
                                                            2
                                                        ? DynamicColors
                                                            .buttonSecondaryColor
                                                        : null,
                                                    thirdStar: int.parse(controller
                                                                .oceansStagesModel!
                                                                .data![jIndex]
                                                                .isStageComplete!
                                                                .stars!) >=
                                                            1
                                                        ? DynamicColors
                                                            .buttonSecondaryColor
                                                        : null,
                                                  ),
                                          ))
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        ///Bottom Lock Circle
                      ],
                    ),
            ],
          );
        });
  }
}

class CoinWidget extends StatelessWidget {
  CoinWidget({super.key, this.color});

  DashboardController controller = Get.find();

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(builder: (controller) {
      return GestureDetector(
        onTap: () async {
          if (color == null) {
            if (Api.singleton.sp.read("guest") == true) {
              Future.delayed(Duration(microseconds: 100), () {
                // ignore: use_build_context_synchronously
                notAvailableFeature(context, onTap: () {
                  Get.back();
                  Get.back();
                });
              });
            }
            Get.toNamed(Routes.shop);
            final AudioPlayerService audioService =
                Get.find<AudioPlayerService>();

            if (audioService.playerState.value == PlayerState.playing) {
              audioService.stop();
            }

            // await controller.pauseOceanSound();
          }
        },
        child: Container(
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                bottomLeft: Radius.circular(40),
                topRight: Radius.circular(15),
                bottomRight: Radius.circular(15),
              )),
          child: Row(
            children: [
              svg.SvgPicture.asset("assets/badge.svg"),
              SizedBox(
                width: 3,
              ),
              controller.userDetails == null
                  ? Text(
                      "0",
                      style: skranjiRegular(color: DynamicColors.buttonColor),
                    )
                  : Obx(() {
                      return Text(
                        controller.userDetails!.totalCoins!.value.toString(),
                        style: skranjiRegular(color: DynamicColors.buttonColor),
                      );
                    }),
              SizedBox(
                width: 3,
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(
                  color: color ?? DynamicColors.secondaryColor,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Icon(
                  Icons.add,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
