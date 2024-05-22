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

class Experience extends StatelessWidget {
  Experience({super.key});

  List<IconsModel> list = [
    IconsModel(image: "",
        title: "By helping me prepare for formal examination",
        isSelected: false.obs),
    IconsModel(image: "",
        title: "I want to start a Business",
        isSelected: false.obs),
    IconsModel(image: "",
        title: "I want to invest in Crypto",
        isSelected: false.obs),
    IconsModel(image: "",
        title: "I want to prepare for a changing workplace",
        isSelected: false.obs),
    IconsModel(image: "",
        title: "I’m interested in stocks and shares",
        isSelected: false.obs),
    IconsModel(image: "",
        title: "Other reason",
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
                  Get.toNamed(Routes.dashboard);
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
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 5),
                                    child: Text(list[index].title,
                                      style: skranjiRegular(
                                          color: DynamicColors.black,
                                          fontSize: 14),),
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
