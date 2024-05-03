import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/customPaint.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:super_tooltip/super_tooltip.dart';

class OceanScreen extends StatelessWidget {
  OceanScreen({super.key});

  final _controller = SuperTooltipController();


  List<OceanStages> oceanStages = [
    OceanStages(
        id: 1, isLock: false, activeStars: 0, isOnLastStage: true, stage: "1"),
    OceanStages(
        id: 2, isLock: true, activeStars: 0, isOnLastStage: true, stage: "2"),
    OceanStages(
        id: 3, isLock: true, activeStars: 0, isOnLastStage: false, stage: "3"),
    OceanStages(
        id: 4, isLock: true, activeStars: 0, isOnLastStage: false, stage: "4"),
    OceanStages(
        id: 5, isLock: true, activeStars: 0, isOnLastStage: false, stage: "5"),
    OceanStages(
        id: 6, isLock: true, activeStars: 0, isOnLastStage: false, stage: "6"),
    OceanStages(
        id: 7, isLock: true, activeStars: 0, isOnLastStage: false, stage: "7"),
    OceanStages(
        id: 8, isLock: true, activeStars: 0, isOnLastStage: false, stage: "8"),
    OceanStages(
        id: 9, isLock: true, activeStars: 0, isOnLastStage: false, stage: "9"),
    OceanStages(
        id: 10,
        isLock: true,
        activeStars: 0,
        isOnLastStage: false,
        stage: "10"),
    OceanStages(
        id: 11,
        isLock: true,
        activeStars: 0,
        isOnLastStage: false,
        stage: "11"),
    OceanStages(
        id: 12,
        isLock: true,
        activeStars: 0,
        isOnLastStage: false,
        stage: "12"),
  ];

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 10, right: 10, top: kToolbarHeight),
                child: GestureDetector(
                  onTap: (){
                    Get.toNamed(Routes.courses);
                  },
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Business and money skillz",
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
              height: 50,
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
            //                         image: DecorationImage(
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

            ListView.builder(

                ///if length is 11
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: oceanStages.length.isEven
                    ? oceanStages.length ~/ 2
                    : (oceanStages.length / 2).toDouble().ceil(),
                itemBuilder: (context, i) {
                  int j = (i - 1) + (i + 1);
                  int index = i == 0 ? 0 : j;
                  int jIndex = index + 1;
                  print("index is $index");
                  print("jIndex is $jIndex");
                  // print("ocean is ${(oceanStages.length / 2).toDouble().ceil()}");
                  return Column(
                    children: [
                      Stack(
                        alignment: Alignment(0.3, -1.5),
                        children: [
                          ///Top Border Curved Line
                          Align(
                              alignment: Alignment(-0.5, -0.2),
                              child: svg.SvgPicture.asset(
                                  "assets/bottom/topDotted.svg",
                                  color: index >= oceanStages.length - 1
                                      ? Colors.transparent
                                      : Colors.white)),

                          Align(
                            alignment: Alignment(0.3, -0.6),
                            child: Tooltip(
                              preferBelow: false,

                              verticalOffset: 20,
                              margin: EdgeInsets.only(bottom: 5,right: 20),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.transparent
                              ),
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
                                        child:  Padding(
                                          padding: const EdgeInsets.only(top: 7),
                                          child: Text(
                                            "Stage ${oceanStages[index].stage}",style: skranjiRegular(),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              ),
                              triggerMode: TooltipTriggerMode.longPress,

                              child: GestureDetector(
                                onTap:(){
                                  if(oceanStages[index].isLock == false){
                                    Get.toNamed(Routes.quizStart);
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
                                              color: oceanStages[index]
                                                              .isOnLastStage ==
                                                          true ||
                                                      oceanStages[index].isLock ==
                                                          false
                                                  ? DynamicColors
                                                      .buttonSecondaryColor
                                                  : DynamicColors.customRedLight),
                                          child: Container(
                                            margin: EdgeInsets.only(
                                                top: 1, bottom: 2, right: 3),
                                            decoration: oceanStages[index].isLock ==
                                                    false
                                                ? BoxDecoration(
                                                    color:
                                                        DynamicColors.buttonColor,
                                                    shape: BoxShape.circle)
                                                : BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: oceanStages[index]
                                                                .isOnLastStage ==
                                                            true
                                                        ? DynamicColors.buttonColor
                                                        : DynamicColors.customRed,
                                                    image: DecorationImage(
                                                        image: Svg(
                                                          oceanStages[
                                                          index]
                                                              .isOnLastStage ==
                                                              true
                                                              ? "assets/lock.svg"
                                                              :  "assets/lockWhite.svg"  ,))),
                                            child: oceanStages[index].isLock == true
                                                ? SizedBox.shrink()
                                                : Center(
                                                    child: Text(
                                                      oceanStages[index].stage,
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
                                                painter: TopStar(
                                                  firstStar: oceanStages[index]
                                                              .activeStars >=
                                                          3
                                                      ? DynamicColors
                                                          .buttonSecondaryColor
                                                      : null,
                                                  secondStar: oceanStages[index]
                                                              .activeStars >=
                                                          2
                                                      ? DynamicColors
                                                          .buttonSecondaryColor
                                                      : null,
                                                  thirdStar: oceanStages[index]
                                                              .activeStars >=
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
                                                painter: ThirdStar(
                                                  firstStar: oceanStages[index]
                                                              .activeStars >=
                                                          1
                                                      ? DynamicColors
                                                          .buttonSecondaryColor
                                                      : null,
                                                  secondStar: oceanStages[index]
                                                              .activeStars >=
                                                          2
                                                      ? DynamicColors
                                                          .buttonSecondaryColor
                                                      : null,
                                                  thirdStar: oceanStages[index]
                                                              .activeStars >=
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
                      jIndex >= oceanStages.length 
                          ? SizedBox.shrink()
                          // : oceanStages.length.isOdd
                          //  ? jIndex == oceanStages.length
                          //      ? SizedBox.shrink()
                          //      : Stack(
                          //          children: [
                          //            ///Bottom Border Curved Line
                          //            Align(
                          //                alignment: Alignment(0.9, 0.5),
                          //                child: svg.SvgPicture.asset(
                          //                  "assets/bottom/bottomDottedNew.svg",
                          //                  color: Colors.white,
                          //                )),
                          //
                          //            Align(
                          //              alignment: Alignment(1, 0),
                          //              child: SizedBox(
                          //                width: 100,
                          //                height: 80,
                          //                child: Stack(
                          //                  children: [
                          //                    Container(
                          //                      height: 70,
                          //                      width: 70,
                          //                      decoration: BoxDecoration(
                          //                          shape: BoxShape.circle,
                          //                          color: oceanStages[jIndex]
                          //                                          .isOnLastStage ==
                          //                                      true &&
                          //                                  oceanStages[jIndex]
                          //                                          .isLock ==
                          //                                      false
                          //                              ? DynamicColors
                          //                                  .buttonSecondaryColor
                          //                              : DynamicColors
                          //                                  .customRedLight),
                          //                      child: Container(
                          //                        margin: EdgeInsets.only(
                          //                            top: 1,
                          //                            bottom: 2,
                          //                            right: 3),
                          //                        decoration: BoxDecoration(
                          //                            shape: BoxShape.circle,
                          //                            color:oceanStages[jIndex]
                          //                                .isOnLastStage ==
                          //                                true ||
                          //                                oceanStages[jIndex].isLock ==
                          //                                    false
                          //                                ? DynamicColors.buttonColor
                          //                                :
                          //                                DynamicColors.customRed,
                          //                            image: DecorationImage(
                          //                                image: Svg(
                          //                                    "assets/lock.svg",color: oceanStages[jIndex]
                          //                                    .isOnLastStage ==
                          //                                    true ||
                          //                                    oceanStages[jIndex].isLock ==
                          //                                        false
                          //                                    ?null: Colors.white))),
                          //                      ),
                          //                    ),
                          //                    Align(
                          //                        alignment: Alignment(1, -8),
                          //                        child: svg.SvgPicture.asset(
                          //                            "assets/midStar.svg"))
                          //                  ],
                          //                ),
                          //              ),
                          //            ),
                          //
                          //            ///Bottom Lock Circle
                          //          ],
                          //        )
                          : Stack(
                              children: [
                                ///Bottom Border Curved Line
                                Align(
                                    alignment: Alignment(0.9, 0.5),
                                    child: svg.SvgPicture.asset(
                                      "assets/bottom/bottomDottedNew.svg",
                                      color: jIndex >= oceanStages.length - 1
                                          ? Colors.transparent
                                          :Colors.white,
                                    )),

                                Align(
                                  alignment: Alignment(1, 0),
                                  child: TooltipVisibility(
                                    visible: true,
                                    child: Tooltip(
                                      preferBelow: false,

                                      verticalOffset: 20,
                                      margin: EdgeInsets.only(bottom: 10,right: 0),
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          color: Colors.transparent
                                      ),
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
                                                  child:  Padding(
                                                    padding: const EdgeInsets.only(top: 7),
                                                    child: Text(
                                                      "Stage ${oceanStages[jIndex].stage}",style: skranjiRegular(),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          )
                                      ),
                                      triggerMode: TooltipTriggerMode.longPress,

                                      child: GestureDetector(
                                        onTap:(){
                                          if(oceanStages[jIndex].isLock == false){
                                            Get.toNamed(Routes.quizStart);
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
                                                    color: oceanStages[jIndex]
                                                                    .isOnLastStage ==
                                                                true ||
                                                            oceanStages[jIndex]
                                                                    .isLock ==
                                                                false
                                                        ? DynamicColors
                                                            .buttonSecondaryColor
                                                        : DynamicColors
                                                            .customRedLight),
                                                child: Container(
                                                  margin: EdgeInsets.only(
                                                      top: 1, bottom: 2, right: 3),
                                                  decoration: oceanStages[jIndex]
                                                              .isLock ==
                                                          false
                                                      ? BoxDecoration(
                                                          color: DynamicColors
                                                              .buttonColor,
                                                          shape: BoxShape.circle)
                                                      : BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          color: oceanStages[jIndex]
                                                                      .isOnLastStage ==
                                                                  true
                                                              ? DynamicColors
                                                                  .buttonColor
                                                              : DynamicColors
                                                                  .customRed,
                                                          image: DecorationImage(
                                                              image: Svg(
                                                                oceanStages[
                                                                jIndex]
                                                                    .isOnLastStage ==
                                                                    true
                                                                    ? "assets/lock.svg"
                                                                    :  "assets/lockWhite.svg"  ,
                                                                  ))),
                                                  child: oceanStages[jIndex].isLock ==
                                                          true
                                                      ? SizedBox.shrink()
                                                      : Center(
                                                          child: Text(
                                                            oceanStages[jIndex].stage,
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
                                                    painter: SecondStar(
                                                      firstStar: oceanStages[jIndex]
                                                                  .activeStars >=
                                                              3
                                                          ? DynamicColors
                                                              .buttonSecondaryColor
                                                          : null,
                                                      secondStar: oceanStages[jIndex]
                                                                  .activeStars >=
                                                              2
                                                          ? DynamicColors
                                                              .buttonSecondaryColor
                                                          : null,
                                                      thirdStar: oceanStages[jIndex]
                                                                  .activeStars >=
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
                }),
          ],
        ),
      ),
    );
  }
}

class CoinWidget extends StatelessWidget {
  const CoinWidget({
    super.key,
    this.color
  });
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        if(color == null){
          Get.toNamed(Routes.shop);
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
            Text(
              "100",
              style: skranjiRegular(
                  color: DynamicColors.buttonColor),
            ),
            SizedBox(
              width: 3,
            ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 4),
              decoration: BoxDecoration(
                color: color?? DynamicColors.secondaryColor,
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
  }
}

class OceanStages {
  int id;
  int activeStars;
  bool isLock;
  String stage;
  bool isOnLastStage;

  OceanStages({
    required this.id,
    required this.activeStars,
    required this.isLock,
    required this.stage,
    required this.isOnLastStage,
  });
}
