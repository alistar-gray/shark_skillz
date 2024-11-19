import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';

class BeforeQuizStart extends StatefulWidget {
  BeforeQuizStart({super.key});

  @override
  State<BeforeQuizStart> createState() => _BeforeQuizStartState();
}

class _BeforeQuizStartState extends State<BeforeQuizStart> {
  final int oceanId = Get.arguments["oceanId"];
  final int id = Get.arguments["stageId"];

  DashboardController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.getAllStages(id, oceanId);
  }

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
              SizedBox(
                height: kToolbarHeight,
              ),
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Text(
                    "It costs 10 coins to unlock the stage.\n Let's learn some SharkSkillz",
                    style: josefRegular(color: DynamicColors.buttonColor),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              Spacer(),
              CustomButton(
                text: "Continue",
                isLong: true,
                onTap: () {
                  // if(controller.stageData.any((e)=>e.isLessonComplete != null)){
                  // if (controller.stagesModel!.data!.isEmpty) {
                  //   controller.getMiniQuiz(id, oceanId);
                  //   Get.offNamed(Routes.miniQuizStart);
                  // } else {
                  Get.offNamed(Routes.quizStart);
                  // }
                  // }else{
                  //   Alert(
                  //     onWillPopActive: true,
                  //     context: context,
                  //     title: "Your coins will be deducted if you start this stage!! Do you want to continue",
                  //     closeIcon: SizedBox.shrink(),
                  //
                  //     content: Column(
                  //       children: [
                  //         SizedBox(height: 20,),
                  //         Padding(
                  //           padding: const EdgeInsets.symmetric(horizontal: 13),
                  //           child: Row(
                  //             children: [
                  //               CustomContainer(
                  //                 color: DynamicColors.accentColor,
                  //                 buttonSecondaryColor: DynamicColors.accentColor,
                  //                 buttonPrimaryColor: DynamicColors.accentColor,
                  //                 onTap: (){
                  //                   Get.back();
                  //                 },
                  //                 padding: EdgeInsets.symmetric(vertical: 12, horizontal: 30),
                  //                 borderColor: Colors.transparent,
                  //                 borderRadius: BorderRadius.circular(10),
                  //                 child: Text("Cancel",style: skranjiBold(
                  //                     color: DynamicColors.black,
                  //                     fontSize: 15),),
                  //
                  //
                  //               ),
                  //               SizedBox(width: 10,),
                  //               CustomButton(
                  //                 text: "Continue",
                  //                 isLong: true,
                  //                 onTap: () {
                  //                   Get.back();
                  //                   controller.coinsDetect(id,oceanId);
                  //                   Get.offNamed(Routes.quizStart);
                  //
                  //
                  //                 },
                  //                 padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                  //                 borderColor: Colors.transparent,
                  //                 borderRadius: BorderRadius.circular(10),
                  //                 style: skranjiBold(
                  //                     color: DynamicColors.buttonSecondaryColor, fontSize: 15),
                  //               ),
                  //             ],
                  //           ),
                  //         ),
                  //       ],
                  //     ),
                  //
                  //     style: AlertStyle(
                  //         titleStyle: josefRegular( color: Colors.black, fontWeight: FontWeight.w200),
                  //         backgroundColor: DynamicColors.whiteColor,
                  //
                  //         animationDuration: Duration(milliseconds: 400),
                  //         animationType: AnimationType.fromTop,
                  //         alertAlignment: Alignment.center,
                  //         isButtonVisible: false,
                  //
                  //         isOverlayTapDismiss: false
                  //     ),
                  //
                  //   ).show();
                  // }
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
