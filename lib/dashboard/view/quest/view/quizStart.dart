import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/view/ocean.dart';

class QuizStart extends StatelessWidget {
  const QuizStart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(height: Utils.height(context),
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
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          elevation: 20,
          actions: [
            CoinWidget(),
            SizedBox(width: 10,)
          ],

        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20,),
                    Text("Lesson 1",style: josefRegular(),),
                    SizedBox(height: 10,),
                    Text("Business and Money Skillz",style: josefRegular(),),
                    SizedBox(height: 30,),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SvgPicture.asset("assets/businessSkills.svg"),
                        SizedBox(width: 10,),
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text("Business Skills",style: josefRegular(),),
                        ),
                        SizedBox(width: 20,),
                        SvgPicture.asset("assets/businessQuestion.svg"),
                        SizedBox(width: 10,),
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text("1 Question",style: josefRegular(),),
                        ),
                      ],
                    ),
                    SizedBox(height: 20,),
                    Row(
                      children: [
                        SvgPicture.asset("assets/whiteWatch.svg"),
                        SizedBox(width: 10,),
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text("5 minutes",style: josefRegular(),),
                        ),

                      ],
                    ),
                  ],
                ),
              ),
              Divider(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20,),
                    Text("Whether physical or digital,the value of currency is determined by economic factors, Whether physical or digital, the value of currency is determined by economic factors.Whether physical or digital,the value of currency is determined by economic factors, Whether physical or digital, the value of currency is determined by economic factors.",style: josefRegular(),),
                    SizedBox(height: 20,),
                    Image.asset("assets/gifs/rotation.gif"),
                    SizedBox(height: 30,),
                    CustomButton(
                      text: "Start",
                      isLong: true,
                      onTap: () {
                        Get.offNamed(Routes.questQA);
                      },
                      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                      borderColor: Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      style: skranjiBold(
                          color: DynamicColors.buttonSecondaryColor, fontSize: 15),
                    ),
                    SizedBox(height: 30,),
                  ],
                ),
              )
            ],
          ),
        )
      ),
    );
  }
}
