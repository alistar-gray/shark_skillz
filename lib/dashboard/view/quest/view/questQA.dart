import 'dart:async';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:fluttericon/font_awesome_icons.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/view/quest/model/questModel.dart';

class QuestQA extends StatefulWidget {
  QuestQA({super.key});

  @override
  State<QuestQA> createState() => _QuestQAState();
}

class _QuestQAState extends State<QuestQA> {
  RxInt pageIndex = 0.obs;

  final List<QuestModel> questModelList = [
    QuestModel(
        wrongs: 0,
        question: 'What is expense/cost?',
        isQuestionTrue: "check".obs,
        answers: [
          Answer(
              isQuestionTrue: "check".obs,
              answer:
                  "A company owned by shareholders which operates in several countries.",
              isTrue: false.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer: "A plan to show how much money you earned.",
              isTrue: false.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer: "Cost/expense which remain the same every month.",
              isTrue: false.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer: "Something that makes you spend money",
              isTrue: true.obs),
        ]),
    QuestModel(
        wrongs: 0,
        question: 'What is Budget?',
        isQuestionTrue: "check".obs,
        answers: [
          Answer(
              isQuestionTrue: "check".obs,
              answer: "The money you need to spend all year.",
              isTrue: false.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer: "A spending plan based on income and expenses.",
              isTrue: true.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer: "Something that you must pay for that wasn’t planed.",
              isTrue: false.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer:
                  "A company that pay fees to mother company to use their brand. ",
              isTrue: false.obs),
        ]),
    QuestModel(
        wrongs: 0,
        question: 'What is Investment?',
        isQuestionTrue: "check".obs,
        answers: [
          Answer(
              isQuestionTrue: "check".obs,
              answer: "Money that is earned from doing work?",
              isTrue: false.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer: "To put money into something to make profit.",
              isTrue: true.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer: "Something that you must pay for that wasn’t planed.",
              isTrue: false.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer:
                  "A company that pay fees to mother company to use their brand.",
              isTrue: false.obs),
        ]),
    QuestModel(
        wrongs: 0,
        question: 'What is Marketing?',
        isQuestionTrue: "check".obs,
        answers: [
          Answer(
              isQuestionTrue: "check".obs,
              answer: "What companies use to promote and sell their project.",
              isTrue: true.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer: "To put money into something to make profit.",
              isTrue: false.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer: "A spending plan based on income and expenses.",
              isTrue: false.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer: "A privately owned company.",
              isTrue: false.obs),
        ]),
    QuestModel(
        wrongs: 0,
        question: 'What is Family Business?',
        isQuestionTrue: "check".obs,
        answers: [
          Answer(
              isQuestionTrue: "check".obs,
              answer: "A plan to know how much will you earn or save.",
              isTrue: false.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer: "When two or more people owned a business.",
              isTrue: false.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer: "A privately owned company.",
              isTrue: true.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer:
                  "Cost may change depending on the performance of your business.",
              isTrue: false.obs),
        ]),
    QuestModel(
        wrongs: 0,
        question: 'What is Partnership?',
        isQuestionTrue: "check".obs,
        answers: [
          Answer(
              isQuestionTrue: "check".obs,
              answer: "Give money or goods to help an organization or person.",
              isTrue: false.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer: "When two or more people owned a business.",
              isTrue: true.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer: "Someone who runs his or her business.",
              isTrue: false.obs),
          Answer(
              isQuestionTrue: "check".obs,
              answer:
                  "Cost may change depending on the performance of your business.",
              isTrue: false.obs),
        ]),
  ];

  final RxInt _counter = 0.obs;

  Timer? _timer;
  final CarouselController controller = CarouselController();

  void startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
        _counter.value++;
        timerText(); // Call timerText function after decrementing counter

    });
  }

  String timerText() {
    int minutes = _counter.value ~/ 60;
    int seconds = _counter.value % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    startTimer();
  }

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
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Flexible(
                          flex: 2,
                          child: IconButton(
                            icon: Icon(Icons.close),
                            color: Colors.white,
                            onPressed: () {
                              Get.back();
                            },
                          )),
                      Flexible(
                          flex: 8,
                          child: Obx(() {
                            print(
                                "page index is ${1 / (6 - (pageIndex.value + 1))}");
                            return LinearProgressIndicator(
                              value: (pageIndex.value) * (1 / 6),
                              color: DynamicColors.buttonSecondaryColor,
                              minHeight: 25,
                              borderRadius: BorderRadius.circular(15),
                            );
                          }))
                    ],
                  ),
                ),
                SizedBox(height: 20),
                CarouselSlider.builder(
                    carouselController: controller,
                    itemCount: questModelList.length,
                    itemBuilder:
                        (BuildContext context, int index, int pageViewIndex) {
                      return Scaffold(
                        backgroundColor: Colors.transparent,
                        body: Column(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                          flex: 7,
                                          child: Text(
                                            questModelList[index].question,
                                            style: skranjiRegular(fontSize: 16),
                                          )),
                                      Expanded(
                                          flex: 2,
                                          child: CustomContainer(
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 5,
                                                      vertical: 7),
                                              child: Center(
                                                child: Obx(() {
                                                  return Text(
                                                    timerText(),
                                                    style: skranjiRegular(
                                                        fontSize: 16,
                                                        color: DynamicColors
                                                            .buttonSecondaryColor),
                                                  );
                                                }),
                                              ),
                                            ),
                                          ))
                                    ],
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  ListView.builder(
                                      shrinkWrap: true,
                                      padding: EdgeInsets.zero,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount:
                                          questModelList[index].answers.length,
                                      itemBuilder: (context, i) {
                                        Answer answer =
                                            questModelList[index].answers[i];

                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 15),
                                          child: Obx(() {
                                            return CustomContainer(
                                              onTap: () {
                                                if (questModelList[index]
                                                        .isQuestionTrue
                                                        .value ==
                                                    "check") {
                                                  if (answer.isTrue.value ==
                                                      true) {
                                                    questModelList[index]
                                                        .isQuestionTrue
                                                        .value = "correct";
                                                    answer.isQuestionTrue
                                                        .value = "correct";
                                                  } else {
                                                    questModelList[index]
                                                            .wrongs =
                                                        questModelList[index]
                                                                .wrongs +
                                                            1;
                                                    questModelList[index]
                                                        .isQuestionTrue
                                                        .value = "incorrect";
                                                    answer.isQuestionTrue
                                                        .value = "incorrect";
                                                    for (int j = 0;
                                                        j <
                                                            questModelList[
                                                                    index]
                                                                .answers
                                                                .length;
                                                        j++) {
                                                      if (questModelList[index]
                                                              .answers[j]
                                                              .isTrue
                                                              .value ==
                                                          true) {
                                                        questModelList[index]
                                                            .answers[j]
                                                            .isQuestionTrue
                                                            .value = "correct";
                                                        // setState(() {
                                                        //
                                                        // });
                                                      }
                                                    }
                                                  }
                                                }
                                              },
                                              buttonSecondaryColor:
                                                  questionPrimaryColor(
                                                      questModelList[index]
                                                          .isQuestionTrue
                                                          .value,
                                                      answer.isQuestionTrue
                                                          .value),
                                              buttonPrimaryColor:
                                                  questionSecondaryColor(
                                                      questModelList[index]
                                                          .isQuestionTrue
                                                          .value,
                                                      answer.isQuestionTrue
                                                          .value),
                                              color: questionColor(
                                                  questModelList[index]
                                                      .isQuestionTrue
                                                      .value,
                                                  answer.isQuestionTrue.value),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 10,
                                                        vertical: 15),
                                                child: Text(
                                                  answer.answer,
                                                  style: skranjiRegular(
                                                    fontSize: 16,
                                                    color: questionTextColor(
                                                        questModelList[index]
                                                            .isQuestionTrue
                                                            .value,
                                                        answer.isQuestionTrue
                                                            .value),
                                                  ),
                                                ),
                                              ),
                                            );
                                          }),
                                        );
                                      }),
                                ],
                              ),
                            ),
                            Spacer(),
                            Obx(() {
                              return questionValue(
                                  questModelList[index].isQuestionTrue.value,
                                  index);
                            }),
                            SizedBox(height: 20,),
                          ],
                        ),
                      );
                    },
                    options: CarouselOptions(
                      height: Utils.height(context) / 1.15,
                      initialPage: 0,
                      enableInfiniteScroll: false,
                      reverse: false,
                      autoPlay: false,
                      autoPlayInterval: Duration(seconds: 3),
                      autoPlayAnimationDuration: Duration(milliseconds: 800),
                      autoPlayCurve: Curves.fastOutSlowIn,
                      enlargeCenterPage: false,
                      scrollPhysics: NeverScrollableScrollPhysics(),
                      aspectRatio: 16 / 9,
                      viewportFraction: 1,
                      onPageChanged: (value, reason) {
                        pageIndex.value = value;
                      },
                      scrollDirection: Axis.horizontal,
                    )),
              ],
            ),
          ),
        ));
  }

  questionTextColor(value, answerValue) {
    switch (value) {
      case "correct":
        if (answerValue == "check") {
          return Colors.black;
        }
        return DynamicColors.buttonSecondaryColor;
      case "incorrect":
        if (answerValue == "check") {
          return Colors.black;
        } else if (answerValue == "correct") {
          return DynamicColors.buttonSecondaryColor;
        }
        return Colors.white;
      default:
        return Colors.black;
    }
  }

  questionPrimaryColor(value, answerValue) {
    switch (value) {
      case "correct":
        if (answerValue == "check") {
          return Colors.grey;
        }
        return DynamicColors.buttonPrimaryColor;
      case "incorrect":
        if (answerValue == "check") {
          return Colors.grey;
        } else if (answerValue == "correct") {
          return DynamicColors.buttonPrimaryColor;
        }
        return DynamicColors.customRed;
      default:
        return Colors.grey;
    }
  }

  questionSecondaryColor(value, answerValue) {
    switch (value) {
      case "correct":
        if (answerValue == "check") {
          return Colors.grey;
        }
        return DynamicColors.buttonSecondaryColor;
      case "incorrect":
        if (answerValue == "check") {
          return Colors.grey;
        } else if (answerValue == "correct") {
          return DynamicColors.businessSecondaryColor;
        }
        return DynamicColors.customRed;
      default:
        return Colors.grey;
    }
  }

  questionColor(value, answerValue) {
    switch (value) {
      case "correct":
        if (answerValue == "check") {
          return Colors.white;
        }
        return DynamicColors.buttonColor;
      case "incorrect":
        if (answerValue == "check") {
          return Colors.white;
        } else if (answerValue == "correct") {
          return DynamicColors.buttonColor;
        }
        return DynamicColors.customRedLight;
      default:
        return Colors.white;
    }
  }

  questionValue(value, index) {
    switch (value) {
      case "correct":
        return Container(
          color: DynamicColors.primaryColor,
          child: Column(
            children: [
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Icon(
                      FontAwesome.ok_circled,
                      color: Colors.white,
                    ),
                    SizedBox(
                      width: 2,
                    ),
                    Text(
                      "Correct",
                      style: skranjiRegular(),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                child: CustomContainer(
                  onTap: () {

                    if (pageIndex.value >= questModelList.length - 1) {
                      int j = 0;
                      _timer?.cancel();
                      String timeText = timerText();
                      for(int i =0; i < questModelList.length;i++){
                       j = j + questModelList[i].wrongs;
                      }
                      int a = j >= (questModelList.length*4)?100: (j * 100)~/(questModelList.length*4);
                      int accuracy = 100 - a;

                      print("accuracy is $accuracy");
                      Get.offNamed(Routes.completeQuest,arguments: {
                        "accuracy":accuracy.toString(),
                        "timeText":timeText.toString(),
                      });
                    }
                    controller.nextPage();
                  },
                  width: Utils.width(context),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 15),
                    child: Center(
                      child: Text(
                        "Continue",
                        style: skranjiRegular(
                            fontSize: 16,
                            color: DynamicColors.buttonSecondaryColor),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      case "incorrect":
        return Container(
          color: DynamicColors.redLightBottom,
          child: Column(
            children: [
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Icon(
                      FontAwesome.cancel_circled,
                      color: DynamicColors.customRed,
                    ),
                    SizedBox(
                      width: 2,
                    ),
                    Text(
                      "Incorrect",
                      style: skranjiRegular(color: DynamicColors.customRed),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                child: CustomContainer(
                  onTap: () {
                    questModelList[index].isQuestionTrue.value = "check";
                    for (int i = 0;
                        i < questModelList[index].answers.length;
                        i++) {
                      questModelList[index].answers[i].isQuestionTrue.value =
                          "check";
                    }
                  },
                  buttonSecondaryColor: DynamicColors.customRed,
                  buttonPrimaryColor: DynamicColors.customRed,
                  color: DynamicColors.customRed,
                  width: Utils.width(context),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 15),
                    child: Center(
                      child: Text(
                        "Try Again",
                        style:
                            skranjiRegular(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      default:
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: CustomContainer(
            buttonSecondaryColor: Colors.grey,
            buttonPrimaryColor: Colors.grey,
            color: Colors.white,
            width: Utils.width(context),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              child: Center(
                child: Text(
                  "Check",
                  style: skranjiRegular(fontSize: 16, color: Colors.black),
                ),
              ),
            ),
          ),
        );
    }
  }
}
