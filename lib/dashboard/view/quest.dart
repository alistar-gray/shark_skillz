import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/customPaint.dart';
import 'package:sharkSkills/Routes/app_pages.dart';

class Quest extends StatelessWidget {
   Quest({super.key});
  List<QuestModel> questionModel = [
    QuestModel(
      question: "Answer 8 questions to reach next level.",
      type: "Easy",
      reward: "20",
    ),
    QuestModel(
      question: "Answer 8 questions to reach next level.",
      type: "Medium",
      reward: "40",
    ),
    QuestModel(
      question: "Answer 8 questions to reach next level.",
      type: "Hard",
      reward: "20",
    ),
    QuestModel(
      question: "Answer the question from the whole pool of questions.",
      type: "Challenge",
      reward: "20",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.secondaryColor.withOpacity(0.8),
      appBar: AppBar(
        elevation: 5,
        backgroundColor: DynamicColors.secondaryColor,
        automaticallyImplyLeading: false,
        title: Text(
          "Quest",
          style: skranjiRegular(color: DynamicColors.whiteColor),
        ),
        centerTitle: true,

      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20,left: 15,right: 15),
        child: ListView.builder(
            shrinkWrap: true,
            itemCount: questionModel.length,
            itemBuilder: (context,index){
          return Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: CustomContainer(
              buttonPrimaryColor: DynamicColors.buttonLightSecondaryColor,
              buttonSecondaryColor: DynamicColors.buttonLightSecondaryColor,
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                  SvgPicture.asset("assets/bottom/quest.svg",height: 20,),
                                  SizedBox(
                                    width: 5,
                                  ),
                                  Text(
                                    "Business & money skillz",
                                    style: skranjiRegular(
                                        color: DynamicColors.whiteColor,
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
                            questionModel[index].type,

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
                                  child: Text(
                                    questionModel[index].question,

                                    style: skranjiRegular(fontSize: 14),
                                  )),
                            )),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                            flex: 4,
                            child: CustomContainer(
                              height: 100,
                              contentPadding: EdgeInsets.all(2),
                              color: DynamicColors.primaryColor,
                              borderRadius: BorderRadius.circular(3),
                              child: Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Column(
                                    children: [
                                      Text(
                                        "Reward",
                                        style: skranjiRegular(
                                            color: DynamicColors
                                                .buttonSecondaryColor),
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset("assets/badge.svg"),
                                          SizedBox(
                                            width: 2,
                                          ),
                                          Text(
                                            questionModel[index].reward,
                                            style: skranjiRegular(
                                                color: DynamicColors
                                                    .buttonSecondaryColor),
                                          ),
                                        ],
                                      )
                                    ],
                                  )),
                            )),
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
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Center(
                          child: Text(
                            "0/8",
                            style: skranjiRegular(
                                color: DynamicColors.buttonSecondaryColor),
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
                        Get.toNamed(Routes.questQA);
                      },
                      padding:
                      EdgeInsets.symmetric(vertical: 12, horizontal: 40),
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
            ),
          );
        }),
      ),
    );
  }
}

class QuestModel{
  String type;
  String question;
  String reward;

  QuestModel({
    required this.type,
    required this.question,
    required this.reward,
});
}
