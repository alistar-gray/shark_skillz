import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/customWidget.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/model/oceansModel.dart';

class Courses extends StatelessWidget {
  Courses({super.key});

  DashboardController controller = Get.find();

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
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          leadingWidth: 50,
          leading: Padding(
            padding: const EdgeInsets.only(left: 10, bottom: 5, top: 5),
            child: AppBarLeading(),
          ),
          centerTitle: true,
          title: Text(
            "Courses",
            style: josefRegular(),
          ),
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          elevation: 20,
        ),
        body: GetBuilder<DashboardController>(builder: (controller) {
          return ListView.builder(
              shrinkWrap: true,
              // physics: NeverScrollableScrollPhysics(),
              itemCount: controller.oceansModel!.data!.length,
              itemBuilder: (context, index) {
                OceansData data = controller.oceansModel!.data![index];
                return GestureDetector(
                  onTap: () {
                    controller.selectOceanStage(data.id!, fromCourses: true);
                  },
                  child: Padding(
                    padding:
                        const EdgeInsets.only(bottom: 10, left: 10, right: 10),
                    child: CustomContainer(
                      color: data.isSelected!.value == true
                          ? DynamicColors.buttonColor
                          : DynamicColors.whiteColor,
                      buttonPrimaryColor: data.isSelected!.value == true
                          ? null
                          : DynamicColors.buttonColor,
                      buttonSecondaryColor: data.isSelected!.value == true
                          ? null
                          : DynamicColors.buttonColor,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        child: Row(
                          children: [
                            CachedNetworkImage(
                              imageUrl: data.image!,
                              height: 50,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            SizedBox(
                              width: Utils.width(context) / 1.55,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    data.name!,
                                    style: skranjiRegular(
                                        color: data.isSelected!.value == true
                                            ? DynamicColors.whiteColor
                                            : DynamicColors.black,
                                        fontSize: 14),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    children: [
                                      data.isSelected!.value == false
                                          ? SizedBox(
                                              width:
                                                  Utils.width(context) / 1.55,
                                              child: Row(
                                                children: [
                                                  Flexible(
                                                    flex: 3,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              30),
                                                      child:
                                                          LinearProgressIndicator(
                                                        color: DynamicColors
                                                            .buttonSecondaryColor,
                                                        backgroundColor:
                                                            Colors.grey,
                                                        minHeight: 8,
                                                        value: double.parse(data
                                                                    .percentage!) ==
                                                                0
                                                            ? 0
                                                            : (double.parse(data
                                                                    .percentage!) /
                                                                100),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Flexible(
                                                    flex: 3,
                                                    child: Text(
                                                      "${data.percentage} complete",
                                                      style: skranjiRegular(
                                                          color: DynamicColors
                                                              .primaryColorDark,
                                                          fontSize: 9),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  // Flexible(
                                                  //   flex: 2,
                                                  //   child: Row(
                                                  //     children: [
                                                  //       Icon(
                                                  //         Icons
                                                  //             .watch_later_outlined,
                                                  //         color: data.isSelected!
                                                  //                     .value ==
                                                  //                 true
                                                  //             ? DynamicColors
                                                  //                 .whiteColor
                                                  //             : DynamicColors
                                                  //                 .textColorGrey,
                                                  //         size: 15,
                                                  //       ),
                                                  //       Text(
                                                  //           getTimeMethod(data
                                                  //               .createdAt!
                                                  //               .toIso8601String()),
                                                  //           style: skranjiRegular(
                                                  //               color: data.isSelected!
                                                  //                           .value ==
                                                  //                       true
                                                  //                   ? DynamicColors
                                                  //                       .whiteColor
                                                  //                   : DynamicColors
                                                  //                       .textColorGrey,
                                                  //               fontSize: 9)),
                                                  //     ],
                                                  //   ),
                                                  // ),
                                                ],
                                              ),
                                            )

                                          // Row(
                                          //     children: [
                                          //       Text(
                                          //         "${data.level}. ",
                                          //         style: skranjiRegular(
                                          //             color: DynamicColors
                                          //                 .textColorGrey,
                                          //             fontSize: 9),
                                          //       ),
                                          //       // Icon(
                                          //       //   Icons.watch_later_outlined,
                                          //       //   color: data.isSelected!
                                          //       //               .value ==
                                          //       //           true
                                          //       //       ? DynamicColors.whiteColor
                                          //       //       : DynamicColors
                                          //       //           .textColorGrey,
                                          //       //   size: 15,
                                          //       // ),
                                          //       // Text(
                                          //       //     getTimeMethod(data
                                          //       //         .createdAt!
                                          //       //         .toIso8601String()),
                                          //       //     style: skranjiRegular(
                                          //       //         color: data.isSelected!
                                          //       //                     .value ==
                                          //       //                 true
                                          //       //             ? DynamicColors
                                          //       //                 .whiteColor
                                          //       //             : DynamicColors
                                          //       //                 .textColorGrey,
                                          //       //         fontSize: 9)),
                                          //     ],
                                          //   )
                                          : SizedBox(
                                              width:
                                                  Utils.width(context) / 1.55,
                                              child: Row(
                                                children: [
                                                  Flexible(
                                                    flex: 3,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              30),
                                                      child:
                                                          LinearProgressIndicator(
                                                        color: DynamicColors
                                                            .buttonSecondaryColor,
                                                        backgroundColor:
                                                            Colors.white,
                                                        minHeight: 8,
                                                        value: double.parse(data
                                                                    .percentage!) ==
                                                                0
                                                            ? 0
                                                            : (double.parse(data
                                                                    .percentage!) /
                                                                100),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Flexible(
                                                    flex: 3,
                                                    child: Text(
                                                      "${data.percentage} complete",
                                                      style: skranjiRegular(
                                                          color: DynamicColors
                                                              .whiteColor,
                                                          fontSize: 9),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  // Flexible(
                                                  //   flex: 2,
                                                  //   child: Row(
                                                  //     children: [
                                                  //       Icon(
                                                  //         Icons
                                                  //             .watch_later_outlined,
                                                  //         color: data.isSelected!
                                                  //                     .value ==
                                                  //                 true
                                                  //             ? DynamicColors
                                                  //                 .whiteColor
                                                  //             : DynamicColors
                                                  //                 .textColorGrey,
                                                  //         size: 15,
                                                  //       ),
                                                  //       Text(
                                                  //           getTimeMethod(data
                                                  //               .createdAt!
                                                  //               .toIso8601String()),
                                                  //           style: skranjiRegular(
                                                  //               color: data.isSelected!
                                                  //                           .value ==
                                                  //                       true
                                                  //                   ? DynamicColors
                                                  //                       .whiteColor
                                                  //                   : DynamicColors
                                                  //                       .textColorGrey,
                                                  //               fontSize: 9)),
                                                  //     ],
                                                  //   ),
                                                  // ),
                                                ],
                                              ),
                                            ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              });
        }),
      ),
    );
  }
}
