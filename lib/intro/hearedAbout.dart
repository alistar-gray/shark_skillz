import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/intro/iconsModel.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;

class HeardAbout extends StatelessWidget {
  HeardAbout({super.key});

  List<IconsModel> list = [
    IconsModel(image: "assets/socialIcons/linkedin.svg",
        title: "Linkedin",
        isSelected: false.obs),
    IconsModel(image: "assets/socialIcons/insta.svg",
        title: "Instagram",
        isSelected: false.obs),
    IconsModel(image: "assets/socialIcons/monster.svg",
        title: "Monster",
        isSelected: false.obs),
    IconsModel(image: "assets/socialIcons/fb.svg",
        title: "Facebook",
        isSelected: false.obs),
    IconsModel(image: "assets/socialIcons/friend.svg",
        title: "Through a friend",
        isSelected: false.obs),
    IconsModel(image: "assets/socialIcons/youtube.svg",
        title: "Youtube",
        isSelected: false.obs),
    IconsModel(image: "assets/socialIcons/google.svg",
        title: "Google",
        isSelected: false.obs),
    IconsModel(image: "assets/socialIcons/other.svg",
        title: "Other",
        isSelected: false.obs),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(height: Utils.height(context),
      width: Utils.width(context),
      decoration: BoxDecoration(
          image: DecorationImage(fit: BoxFit.cover,
              image: Svg("assets/background2.svg")
          )
      ),
      child: Scaffold(
        bottomNavigationBar: SizedBox(
          height: kTextTabBarHeight + 30,
          child: Padding(
            padding: EdgeInsets.only(bottom: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CustomButton(
                text: "Continue",
                isLong: true,
                onTap: () {
                  Get.toNamed(Routes.experience);
                },
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                borderColor: Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                style: skranjiBold(
                    color: DynamicColors.buttonSecondaryColor, fontSize: 15),
              ),
            ),
          ),
        ),
        appBar: AppBar(
          leadingWidth: 50,
          leading: Padding(
            padding: const EdgeInsets.only(left: 10, bottom: 5, top: 5),
            child: AppBarLeading(),

          ),
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          elevation: 0,
        ),
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20,),
                Text("Which topic do you want to learn more about?",
                  style: skranjiRegular(
                      color: DynamicColors.whiteColor, fontSize: 15),),
                SizedBox(height: 20,),
                ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: GestureDetector(
                          onTap: () {
                            list[index].isSelected.value =
                            !list[index].isSelected.value;
                          },
                          child: Obx(() {
                            return Container(
                              decoration: BoxDecoration(
                                color: list[index].isSelected.value == true
                                    ? DynamicColors.buttonColor
                                    : Colors.grey[400],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(
                                    top: 2, left: 2, right: 2, bottom: 5),
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 13, horizontal: 10),
                                  decoration: BoxDecoration(
                                    color: list[index].isSelected.value == true
                                        ? DynamicColors.buttonLightColor
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    children: [
                                      svg.SvgPicture.asset(
                                        list[index].image, height: 30,),
                                      SizedBox(width: 10,),
                                      Text(list[index].title,
                                        style: skranjiRegular(
                                            color: DynamicColors.black,
                                            fontSize: 14),),
                                    ],
                                  ),

                                ),
                              ),
                            );
                          }),
                        ),
                      );
                    }),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
