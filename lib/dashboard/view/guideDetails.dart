import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/dashboard/view/guideClass.dart';

class GuideDetails extends StatelessWidget {
  GuideDetails({super.key});

  final GuideModel data = Get.arguments["data"];
  RxInt index = 1.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.secondaryColor.withOpacity(0.8),
      appBar: AppBar(
        elevation: 5,
        leadingWidth: 50,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10, bottom: 5, top: 5),
          child: AppBarLeading(),
        ),
        centerTitle: true,
        backgroundColor: DynamicColors.secondaryColor,
        automaticallyImplyLeading: false,
        title: Text(
          data.title,
          style: skranjiRegular(color: DynamicColors.whiteColor),
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: kBottomNavigationBarHeight,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Obx(() {
                return Text(
                  "01",
                  style: skranjiRegular(
                      fontSize: 13,
                      color: index.value == 2 ? Colors.grey : Colors.white),
                );
              }),
              Text(
                " - ",
                style: skranjiRegular(fontSize: 13, color: Colors.white),
              ),
              Obx(() {
                return Text(
                  "02",
                  style: skranjiRegular(
                      fontSize: 13,
                      color: index.value == 1 ? Colors.grey : Colors.white),
                );
              }),
              Spacer(),
              GestureDetector(
                onTap: () {
                  if (index.value == 1) {
                    index.value = 2;
                  } else {
                    index.value = 1;
                  }
                },
                child: Obx(() {
                  return Text(
                    index.value == 1 ? "Next" : "Back",
                    style: skranjiRegular(fontSize: 14, color: Colors.white),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20,
              ),
              Center(
                child: Image.asset(
                  "assets/gifs/jumping.gif",
                  height: 150,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                data.title,
                style: skranjiBold(color: DynamicColors.whiteColor),
              ),
              SizedBox(
                height: 10,
              ),
              Obx(() {
                return Text(
                  index.value == 1 ? data.description : data.description2,
                  style: skranjiRegular(
                      color: DynamicColors.whiteColor, fontSize: 14),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
