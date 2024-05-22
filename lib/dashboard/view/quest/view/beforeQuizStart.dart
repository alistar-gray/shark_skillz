import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';

class BeforeQuizStart extends StatelessWidget {
  const BeforeQuizStart({super.key});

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
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: kToolbarHeight,),
              Image.asset(
                "assets/gifs/highFive.gif",
                height: Utils.height(context) / 3,
              ),
              SizedBox(
                height: 10,
              ),
              CustomContainer(
                buttonPrimaryColor: DynamicColors.buttonColor,
                buttonSecondaryColor: DynamicColors.buttonColor,
                isGradient: true,
                buttonGradientColor1: DynamicColors.buttonPrimaryColor,
                buttonGradientColor2: DynamicColors.buttonSecondaryColor,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 12),
                  child: Text("It cost 10 coins to unlock the stage.\n Let’s learn some SharkSkillz",style: josefRegular(color: DynamicColors.buttonColor),textAlign: TextAlign.center,),
                ),
              ),
              Spacer(),
              CustomButton(
                text: "Continue",
                isLong: true,
                onTap: () {
                  Get.toNamed(Routes.quizStart);
                },
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                borderColor: Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                style: skranjiBold(
                    color: DynamicColors.buttonSecondaryColor, fontSize: 15),
              ),
              SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
