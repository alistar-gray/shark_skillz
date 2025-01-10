import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:path/path.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/model/badgesModel.dart';

class UserBadges extends StatelessWidget {
  UserBadges({super.key});

  DashboardController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            width: Utils.width(context),
            height: Utils.height(context) / 4.5,
            child: controller.badgesModel == null
                ? SizedBox.shrink()
                : NotificationListener<ScrollNotification>(
                    onNotification: (scroll) {
                      if (scroll.metrics.pixels ==
                          scroll.metrics.maxScrollExtent) {
                        print("max");
                        if (controller.wait == false) {
                          controller.wait = true;
                          if (controller.badgesModel!.data!.nextPageUrl !=
                              null) {
                            controller.getBadges(
                                fullUrl:
                                    controller.badgesModel!.data!.nextPageUrl);
                            return true;
                          } else {
                            print("next Url Null");
                          }
                        }
                        return false;
                      } else {
                        print("min");
                      }
                      return false;
                    },
                    child:

                        //  ListView.builder(
                        //     itemCount: 1,
                        //     itemBuilder: (context, index) {
                        //       return Container(
                        //         color: Colors.amber,
                        //         height: 250,
                        //         // width: 20,
                        //       );
                        //     })

                        ListView.builder(
                            shrinkWrap: true,
                            padding: EdgeInsets.zero,
                            scrollDirection: Axis.vertical,
                            itemCount:
                                controller.badgesModel!.data!.data!.length,
                            itemBuilder: (context, index) {
                              log("badges length-- :: ${controller.badgesModel!.data!.data!.length}");
                              BadgesData data =
                                  controller.badgesModel!.data!.data![index];
                              return Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: CustomContainer(
                                  onTap: () {
                                    if (data.userBadge == null) {
                                      Get.toNamed(Routes.achievementProgress,
                                          arguments: {
                                            "id": data.id!,
                                          });
                                    }
                                  },
                                  width: Utils.width(context) / 2.5,
                                  color: data.userBadge == null
                                      ? Colors.grey
                                      : Colors.white,
                                  buttonSecondaryColor:
                                      DynamicColors.buttonColor,
                                  buttonPrimaryColor: DynamicColors.buttonColor,
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 20,
                                      ),
                                      data.userBadge == null
                                          ? CachedNetworkImage(
                                              imageUrl: data.avatarLock!,
                                              height: 70,
                                            )
                                          : CachedNetworkImage(
                                              imageUrl: data.avatar!,
                                              height: 50,
                                            ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Spacer(),
                                      Center(
                                        child: Text(
                                          data.goalName!,
                                          textAlign: TextAlign.center,
                                          style: skranjiRegular(
                                              fontSize: 13,
                                              color: Colors.black),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                  ),
          )
        ],
      ),
    );
  }
}
