import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/intro/data/introController.dart';

class Welcome extends StatelessWidget {
  Welcome({super.key});
  IntroController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Utils.height(context),
      width: Utils.width(context),
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage("assets/gifs/background.gif"))),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            Spacer(),
            SizedBox(
              height: Utils.height(context) / 2,
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          width: Utils.width(context) / 1.5,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: LinearGradient(
                                colors: [
                                  DynamicColors.buttonPrimaryColor,
                                  DynamicColors.buttonSecondaryColor,
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              )),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 1, left: 1, right: 1, bottom: 5),
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 30),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: DynamicColors.buttonColor),
                              child: Text(
                                "Welcome to SharkSkillz, learn to grow and have fun’ It should say ‘My name is Z! Welcome to SharkSkillz, the place to learn Business, Finance, Crypto, A.I. and Life skillz. Dive into our Oceans, Challenges and Quests and learn the skillz that matter.",
                                textAlign: TextAlign.center,
                                style: skranjiRegular(
                                    color: DynamicColors.buttonSecondaryColor,
                                    fontSize: 15),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                      right: -60,
                      child: Image.asset(
                        "assets/gifs/waving2.gif",
                        height: Utils.height(context) / 3,
                      )),
                ],
              ),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CustomButton(
                text: "Continue",
                isLong: true,
                onTap: () {
                  controller.getOceans();
                  controller.getAllTopics();
                  Get.toNamed(Routes.topicLearning);
                },
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                borderColor: Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                style: skranjiBold(
                    color: DynamicColors.buttonSecondaryColor, fontSize: 15),
              ),
            ),
            SizedBox(
              height: 20,
            )
          ],
        ),
      ),
    );
  }
}
