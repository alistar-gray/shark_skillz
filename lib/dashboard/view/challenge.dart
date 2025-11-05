import 'package:cached_network_image/cached_network_image.dart';
import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/customPaint.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';
import 'package:sharkSkills/dashboard/model/challengesModel.dart';

class Leaderboard extends StatelessWidget {
  Leaderboard({super.key});

  // List<UserList> usersList = [
  //   UserList(
  //     image: profileOne,
  //     name: "",
  //     experience: "",
  //     flag: "",
  //   ),
  //   UserList(
  //     image: profileTwo,
  //     name: "",
  //     experience: "",
  //     flag: "",
  //   ),
  //   UserList(
  //     image: profileThree,
  //     name: "",
  //     experience: "",
  //     flag: "",
  //   ),
  //
  //   UserList(
  //     image: profileThree,
  //     name: "Chris Wayne",
  //     experience: "910",
  //     flag: "DE",
  //   ),
  //   UserList(
  //     image: profileThree,
  //     name: "Mark",
  //     experience: "890",
  //     flag: "GR",
  //   ),
  //   UserList(
  //     image: profileThree,
  //     name: "Yulia Clark",
  //     experience: "850",
  //     flag: "DE",
  //   ),
  //   UserList(
  //     image: profileThree,
  //     name: "Jacob",
  //     experience: "800",
  //     flag: "ES",
  //   ),
  //   UserList(
  //     image: profileThree,
  //     name: "John",
  //     experience: "780",
  //     flag: "FR",
  //   ),
  //   UserList(
  //     image: profileThree,
  //     name: "Steven",
  //     experience: "730",
  //     flag: "ES",
  //   ),
  //   UserList(
  //     image: profileThree,
  //     name: "David",
  //     experience: "700",
  //     flag: "FR",
  //   ),
  //   UserList(
  //     image: profileThree,
  //     name: "Amelia",
  //     experience: "680",
  //     flag: "RO",
  //   ),
  //   UserList(
  //     image: profileThree,
  //     name: "Santos",
  //     experience: "640",
  //     flag: "ES",
  //   ),
  //   UserList(
  //     image: profileThree,
  //     name: "Martin",
  //     experience: "500",
  //     flag: "GR",
  //   ),
  // ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.secondaryColor.withOpacity(0.8),
      appBar: AppBar(
        elevation: 5,
        backgroundColor: DynamicColors.secondaryColor,
        automaticallyImplyLeading: false,
        title: Text(
          "Challenge",
          style: skranjiRegular(color: DynamicColors.whiteColor),
        ),
        actions: [
          CustomContainer(
            onTap: () {
              Get.toNamed(Routes.courses);
            },
            borderRadius: BorderRadius.circular(3),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Switch Ocean",
                    style: skranjiRegular(
                        color: DynamicColors.buttonSecondaryColor,
                        fontSize: 14),
                  ),
                  SizedBox(
                    width: 3,
                  ),
                  SvgPicture.asset("assets/refresh.svg")
                ],
              ),
            ),
          ),
          SizedBox(
            width: 5,
          )
        ],
      ),
      body: GetBuilder<DashboardController>(builder: (controller) {
        if (controller.challengesModel == null) {
          return Container();
        }

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                SizedBox(
                  height: 20,
                ),
                ListView.builder(
                    itemCount: controller.challengesModel!.data!.data!.length,
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      ChallengesResult data =
                          controller.challengesModel!.data!.data![index];
                      return CustomContainer(
                        buttonPrimaryColor:
                            DynamicColors.buttonLightSecondaryColor,
                        buttonSecondaryColor:
                            DynamicColors.buttonLightSecondaryColor,
                        color: DynamicColors.buttonLightColor,
                        borderRadius: BorderRadius.circular(3),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Column(
                            children: [
                              SizedBox(
                                height: 15,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    flex: 9,
                                    child: CustomPaint(
                                      // size: Size(Utils.width(context)/1.5, (Utils.width(context)/1.5*0.168141592920354).toDouble()), //You can Replace [WIDTH] with your desired width for Custom Paint and height will be calculated automatically
                                      painter: TagCustomPainter(),
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10, top: 10, bottom: 10),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            SvgPicture.asset(
                                              "assets/bottom/quest.svg",
                                              height: 20,
                                            ),
                                            SizedBox(
                                              width: 5,
                                            ),
                                            Text(
                                              data.ocean!.name!,
                                              style: skranjiRegular(
                                                  color:
                                                      DynamicColors.whiteColor,
                                                  fontSize: 13),
                                            ),
                                            SizedBox(
                                              width: 40,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 5,
                                  ),
                                  Flexible(
                                    flex: 3,
                                    child: Text(
                                      "Challenge",
                                      style: skranjiRegular(
                                          color: DynamicColors.primaryColor,
                                          fontSize: 15),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 15,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                      flex: 6,
                                      child: CustomContainer(
                                        height: 100,
                                        contentPadding: EdgeInsets.all(2),
                                        color: DynamicColors.primaryColor,
                                        borderRadius: BorderRadius.circular(3),
                                        child: Padding(
                                            padding: const EdgeInsets.all(8),
                                            child: SingleChildScrollView(
                                              scrollDirection: Axis.vertical,
                                              child: HtmlWidget(
                                                data.description!, //need to change here
                                                textStyle: skranjiRegular(
                                                    fontSize: 14),
                                              ),
                                            )),
                                      )),
                                  // SizedBox(
                                  //   width: 10,
                                  // ),
                                  // Expanded(
                                  //     flex: 4,
                                  //     child: CustomContainer(
                                  //       height: 100,
                                  //       contentPadding: EdgeInsets.all(2),
                                  //       color: DynamicColors.primaryColor,
                                  //       borderRadius: BorderRadius.circular(3),
                                  //       child: Padding(
                                  //           padding: const EdgeInsets.all(8),
                                  //           child: Column(
                                  //             children: [
                                  //               Text(
                                  //                 "Reward",
                                  //                 style: skranjiRegular(
                                  //                     color: DynamicColors
                                  //                         .buttonSecondaryColor),
                                  //               ),
                                  //               SizedBox(
                                  //                 height: 20,
                                  //               ),
                                  //               Row(
                                  //                 mainAxisSize:
                                  //                     MainAxisSize.min,
                                  //                 mainAxisAlignment:
                                  //                     MainAxisAlignment.center,
                                  //                 children: [
                                  //                   SvgPicture.asset(
                                  //                       "assets/badge.svg"),
                                  //                   SizedBox(
                                  //                     width: 2,
                                  //                   ),
                                  //                   Text(
                                  //                     data.rewardPrice
                                  //                         .toString(),
                                  //                     style: skranjiRegular(
                                  //                         color: DynamicColors
                                  //                             .buttonSecondaryColor),
                                  //                   ),
                                  //                 ],
                                  //               )
                                  //             ],
                                  //           )),
                                  //     )),
                                ],
                              ),
                              SizedBox(
                                height: 15,
                              ),
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: DynamicColors.primaryColor,
                                ),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  child: Center(
                                    child: Text(
                                      "${data.correctAnswer! > data.questionsCount! ? data.questionsCount : data.correctAnswer}/${data.totalQuestions}",
                                      style: skranjiRegular(
                                          color: DynamicColors
                                              .buttonSecondaryColor),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 15,
                              ),
                              CustomButton(
                                text: "Start",
                                isLong: true,
                                onTap: () {
                                  Get.toNamed(Routes.questQuiz, arguments: {
                                    "id": data.id,
                                    "oceanId": data.oceanId,
                                    "level": data.level,
                                    "time": data.time,
                                    "type": "challenge",
                                  });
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
                                height: 15,
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                controller.leaderboardModel == null
                    ? SizedBox()
                    : LeaderBoardListWidget()
              ],
            ),
          ),
        );
      }),
    );
  }
}

class LeaderBoardListWidget extends StatelessWidget {
  LeaderBoardListWidget({super.key});
  DashboardController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    if (controller.leaderboardModel!.data!.isEmpty) {
      return SizedBox.shrink();
    }
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            controller.leaderboardModel!.data!.length < 2
                ? SizedBox.shrink()
                : Padding(
                    padding: const EdgeInsets.only(top: 80),
                    child: Column(
                      children: [
                        Stack(
                          alignment: Alignment(0, 1.7),
                          children: [
                            CustomContainer(
                              borderRadius: BorderRadius.circular(100),
                              contentPadding: EdgeInsets.all(3),
                              child: Container(
                                width: 90,
                                height: 90,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                        fit: BoxFit.cover,
                                        alignment: Alignment.topCenter,
                                        image: CachedNetworkImageProvider(
                                            controller
                                                .leaderboardModel!
                                                .data![1]
                                                .user!
                                                .profilePicture!))),
                              ),
                            ),
                            Align(
                                alignment: Alignment(0, 1.7),
                                child: SvgPicture.asset(
                                  "assets/2nd.svg",
                                  height: 40,
                                )),
                          ],
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        Text(
                          controller.leaderboardModel!.data![1].user!.name!,
                          style: skranjiRegular(
                              fontSize: 16,
                              color: DynamicColors.whiteColor.withOpacity(0.8)),
                        ),
                      ],
                    ),
                  ),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                children: [
                  SvgPicture.asset(
                    "assets/crown.svg",
                    height: 30,
                  ),
                  Stack(
                    alignment: Alignment(0, 2),
                    children: [
                      CustomContainer(
                        borderRadius: BorderRadius.circular(100),
                        contentPadding: EdgeInsets.all(3),
                        buttonPrimaryColor: DynamicColors.buttonRedPrimary,
                        buttonSecondaryColor: DynamicColors.buttonRedSecondary,
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              // border: Border.all(color: DynamicColors.buttonSecondaryColor,width: 2),
                              image: DecorationImage(
                                  fit: BoxFit.cover,
                                  alignment: Alignment.topCenter,
                                  image: CachedNetworkImageProvider(controller
                                      .leaderboardModel!
                                      .data![0]
                                      .user!
                                      .profilePicture!))),
                        ),
                      ),
                      Align(
                          alignment: Alignment(0, 2),
                          child: SvgPicture.asset(
                            "assets/1st.svg",
                            height: 50,
                          )),
                    ],
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Text(
                    controller.leaderboardModel!.data![0].user!.name!,
                    style: skranjiRegular(
                        fontSize: 16,
                        color: DynamicColors.whiteColor.withOpacity(0.8)),
                  ),
                ],
              ),
            ),
            controller.leaderboardModel!.data!.length < 3
                ? SizedBox.shrink()
                : Padding(
                    padding: const EdgeInsets.only(top: 80),
                    child: Column(
                      children: [
                        Stack(
                          alignment: Alignment(0, 1.7),
                          children: [
                            CustomContainer(
                              borderRadius: BorderRadius.circular(100),
                              contentPadding: EdgeInsets.all(3),
                              buttonSecondaryColor:
                                  DynamicColors.buttonLightColor,
                              buttonPrimaryColor:
                                  DynamicColors.buttonLightColor,
                              child: Container(
                                width: 90,
                                height: 90,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                        fit: BoxFit.cover,
                                        alignment: Alignment.topCenter,
                                        image: CachedNetworkImageProvider(
                                            controller
                                                .leaderboardModel!
                                                .data![2]
                                                .user!
                                                .profilePicture!))),
                              ),
                            ),
                            Align(
                                alignment: Alignment(0, 1.7),
                                child: SvgPicture.asset(
                                  "assets/3rd.svg",
                                  height: 40,
                                )),
                          ],
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        Text(
                          controller.leaderboardModel!.data![2].user!.name!,
                          style: skranjiRegular(
                              fontSize: 16,
                              color: DynamicColors.whiteColor.withOpacity(0.8)),
                        ),
                      ],
                    ),
                  ),
          ],
        ),
        SizedBox(
          height: 20,
        ),
        controller.leaderboardModel!.data!.length < 4
            ? SizedBox.shrink()
            : ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: controller.leaderboardModel!.data!.length - 3,
                itemBuilder: (context, i) {
                  int index = 3 + i;
                  return Column(
                    children: [
                      Container(
                        color: DynamicColors.buttonLightColor,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 15),
                          child: Row(
                            children: [
                              Text(
                                "${index + 1}",
                                style: skranjiRegular(
                                    fontSize: 14,
                                    color: DynamicColors.primaryColor),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              CountryFlag.fromCountryCode(
                                // usersList[index].flag,
                                controller.leaderboardModel?.data?[index].user
                                        ?.flag
                                        ?.toUpperCase() ??
                                    "",

                                height: 30,
                                width: 30,
                                shape: RoundedRectangle(3),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              Text(
                                controller
                                    .leaderboardModel!.data![index].user!.name!,
                                style: skranjiRegular(
                                    fontSize: 16,
                                    color:
                                        DynamicColors.black.withOpacity(0.8)),
                              ),
                              Spacer(),
                              Text(
                                  "${controller.leaderboardModel!.data![index].score} XP",
                                  style: skranjiRegular(
                                    fontSize: 16,
                                    color: DynamicColors.black.withOpacity(0.8),
                                  )),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }),
      ],
    );
  }
}

class UserList {
  String image;
  String name;
  String flag;
  String experience;

  UserList({
    required this.image,
    required this.name,
    required this.flag,
    required this.experience,
  });
}
