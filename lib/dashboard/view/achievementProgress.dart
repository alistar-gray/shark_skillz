import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/loader.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/model/singleBadgeModel.dart';

class AchievementProgress extends StatefulWidget {
  AchievementProgress({super.key});

  @override
  State<AchievementProgress> createState() => _AchievementProgressState();
}

class _AchievementProgressState extends State<AchievementProgress> {
  int id = Get.arguments["id"];

  DashboardController controller = Get.find();

  @override
  void initState() {
    getBadge();
    super.initState();
  }

  SingleBadgeModel? singleBadgeModel;

  void getBadge() async {
    singleBadgeModel = await controller.getSingleBadge(id);
    controller.update();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColorDark,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(
            Icons.close,
            color: Colors.white,
          ),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: GetBuilder<DashboardController>(builder: (controller) {
        if (singleBadgeModel == null) {
          return Center(
            child: LoaderClass(),
          );
        }
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              singleBadgeModel!.data!.badge!.userBadge == null
                  ? CachedNetworkImage(
                      imageUrl: singleBadgeModel!.data!.badge!.avatarLock!,
                      height: Utils.height(context) / 4,
                    )
                  : CachedNetworkImage(
                      imageUrl: singleBadgeModel!.data!.badge!.avatar!,
                      height: Utils.height(context) / 4,
                    ),
              SizedBox(
                height: 5,
              ),
              Text(
                singleBadgeModel!.data!.badge!.goalName!,
                style: josefRegular(color: Colors.white, fontSize: 25),
              ),
              SizedBox(
                height: 40,
              ),
              singleBadgeModel!.data!.badge!.userBadge != null
                  ? Text(
                      "Completed",
                      textAlign: TextAlign.center,
                      style: josefRegular(color: Colors.white),
                    )
                  : Column(
                      children: [
                        Text(
                          singleBadgeModel!.data!.badge!.description!,
                          // "Finish ${singleBadgeModel!.data!.badge!.goalName!} challenge to unlock this achievement",
                          textAlign: TextAlign.center,
                          style: josefRegular(color: Colors.white),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            Expanded(
                                flex: 10,
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(50),
                                    child: SvgPicture.asset(
                                        "assets/progress.svg"))),
                            SizedBox(
                              width: 10,
                            ),
                            Expanded(
                                flex: 2,
                                child: Text(
                                  "0/1",
                                  style: josefRegular(color: Colors.white),
                                ))
                          ],
                        ),
                      ],
                    ),
            ],
          ),
        );
      }),
    );
  }
}
