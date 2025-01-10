import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/loader.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/intro/data/introController.dart';
import 'package:sharkSkills/intro/model/topicsModel.dart';

class TopicLearning extends StatelessWidget {
  TopicLearning({super.key});

  IntroController controller = Get.find();
  CarouselSliderController carouselController = CarouselSliderController();

  final RxInt carouselIndex = 0.obs;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: Utils.height(context),
      width: Utils.width(context),
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover, image: Svg("assets/background2.svg"))),
      child: Scaffold(
        body: GetBuilder<IntroController>(builder: (controller) {
          if (controller.topicsModel == null &&
              controller.oceansModel == null) {
            return Padding(
              padding: EdgeInsets.only(top: Utils.height(context) / 3),
              child: LoaderClass(),
            );
          } else {
            return SizedBox(
              width: Utils.width(context),
              height: Utils.height(context),
              child: CarouselSlider.builder(
                  carouselController: carouselController,
                  options: CarouselOptions(
                    height: Utils.height(context),
                    initialPage: 0,
                    scrollPhysics: NeverScrollableScrollPhysics(),
                    enableInfiniteScroll: false,
                    reverse: false,
                    autoPlay: false,
                    autoPlayInterval: Duration(seconds: 3),
                    autoPlayAnimationDuration: Duration(milliseconds: 800),
                    autoPlayCurve: Curves.fastOutSlowIn,
                    enlargeCenterPage: false,
                    aspectRatio: 16 / 9,
                    viewportFraction: 1,
                    onPageChanged: (value, reason) {
                      carouselIndex.value = value;
                    },
                    scrollDirection: Axis.horizontal,
                  ),
                  itemCount: controller.topicsModel!.data!.length,
                  itemBuilder: (context, index, pageViewIndex) {
                    // if (index == 0) {
                    //   return OceansTopicsClass(
                    //       i: index,
                    //       onTap: () {
                    //         carouselController.nextPage();
                    //       },
                    //       carouselController: carouselController);
                    // }
                    return TopicsClass(
                        i: index,
                        onTap: () {
                          if (carouselIndex.value <
                              controller.topicsModel!.data!.length) {
                            carouselController.nextPage();
                          }
                        },
                        carouselController: carouselController);
                  }),
            );
          }
        }),
      ),
    );
  }
}

// class OceansTopicsClass extends StatelessWidget {
//   OceansTopicsClass(
//       {super.key,
//       required this.i,
//       required this.onTap,
//       required this.carouselController});
//   int i;
//   VoidCallback onTap;
//   IntroController controller = Get.find();
//   CarouselSliderController carouselController;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: Utils.height(context),
//       width: Utils.width(context),
//       decoration: BoxDecoration(
//           image: DecorationImage(
//               fit: BoxFit.cover, image: Svg("assets/background2.svg"))),
//       child: Scaffold(
//         bottomNavigationBar: SizedBox(
//           height: kTextTabBarHeight + 30,
//           child: Padding(
//             padding: EdgeInsets.only(bottom: 20),
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               child: CustomButton(
//                 text: "Continue",
//                 isLong: true,
//                 onTap: () {
//                   if (controller.oceansModel!.data!
//                       .any((e) => e.isSelected!.value == true)) {
//                     controller.addOceans();
//                     onTap.call();
//                   } else {
//                     BotToast.showText(text: "Please select any topic");
//                   }
//                 },
//                 padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
//                 borderColor: Colors.transparent,
//                 borderRadius: BorderRadius.circular(10),
//                 style: skranjiBold(
//                     color: DynamicColors.buttonSecondaryColor, fontSize: 15),
//               ),
//             ),
//           ),
//         ),
//         appBar: AppBar(
//           leadingWidth: 50,
//           leading: Padding(
//             padding: const EdgeInsets.only(left: 10, bottom: 5, top: 5),
//             child: AppBarLeading(onTap: () {
//               Get.back();
//             }),
//           ),
//           backgroundColor: Colors.transparent,
//           automaticallyImplyLeading: false,
//           elevation: 0,
//         ),
//         backgroundColor: Colors.transparent,
//         body: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(
//                   height: 20,
//                 ),
//                 Text(
//                   "Which topic do you want to learn more about?",
//                   style: skranjiRegular(
//                       color: DynamicColors.whiteColor, fontSize: 18),
//                 ),
//                 SizedBox(
//                   height: 20,
//                 ),
//                 GetBuilder<IntroController>(builder: (controller) {
//                   if (controller.oceansModel == null) {
//                     return Padding(
//                       padding: EdgeInsets.only(top: Utils.height(context) / 3),
//                       child: LoaderClass(),
//                     );
//                   } else if (controller.oceansModel!.data!.isEmpty) {
//                     return Padding(
//                       padding: EdgeInsets.only(top: Utils.height(context) / 3),
//                       child: EmptyData(),
//                     );
//                   }
//
//                   return ListView.builder(
//                       shrinkWrap: true,
//                       physics: NeverScrollableScrollPhysics(),
//                       itemCount: controller.oceansModel!.data!.length,
//                       itemBuilder: (context, index) {
//                         OceansData data = controller.oceansModel!.data![index];
//                         return Padding(
//                           padding: const EdgeInsets.only(bottom: 10),
//                           child: GestureDetector(
//                             onTap: () {
//                               data.isSelected!.value = !data.isSelected!.value;
//                             },
//                             child: Obx(() {
//                               return Container(
//                                 decoration: BoxDecoration(
//                                   color: data.isSelected!.value == true
//                                       ? DynamicColors.buttonColor
//                                       : Colors.grey[400],
//                                   borderRadius: BorderRadius.circular(10),
//                                 ),
//                                 child: Padding(
//                                   padding: const EdgeInsets.only(
//                                       top: 2, left: 2, right: 2, bottom: 5),
//                                   child: Container(
//                                     padding: EdgeInsets.symmetric(
//                                         vertical: 13, horizontal: 10),
//                                     decoration: BoxDecoration(
//                                       color: data.isSelected!.value == true
//                                           ? DynamicColors.buttonLightColor
//                                           : Colors.white,
//                                       borderRadius: BorderRadius.circular(10),
//                                     ),
//                                     child: data.image == null
//                                         ? Text(
//                                             data.name ?? "",
//                                             style: skranjiRegular(
//                                                 color: DynamicColors.black,
//                                                 fontSize: 14),
//                                           )
//                                         : Row(
//                                             children: [
//                                               CachedNetworkImage(
//                                                 imageUrl: data.image!,
//                                                 height: 30,
//                                               ),
//                                               SizedBox(
//                                                 width: 10,
//                                               ),
//                                               Text(
//                                                 data.name ?? "",
//                                                 style: skranjiRegular(
//                                                     color: DynamicColors.black,
//                                                     fontSize: 14),
//                                               ),
//                                             ],
//                                           ),
//                                   ),
//                                 ),
//                               );
//                             }),
//                           ),
//                         );
//                       });
//                 }),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

class TopicsClass extends StatelessWidget {
  TopicsClass(
      {super.key,
      required this.i,
      required this.onTap,
      required this.carouselController});
  int i;
  VoidCallback onTap;
  IntroController controller = Get.find();
  CarouselSliderController carouselController;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Utils.height(context),
      width: Utils.width(context),
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover, image: Svg("assets/background2.svg"))),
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
                  if (i == controller.topicsModel!.data!.length - 1) {
                    controller.addTopics();
                  }
                  onTap.call();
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
            child: i == 0
                ? SizedBox.shrink()
                : AppBarLeading(onTap: () {
                    carouselController.previousPage();
                  }),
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
                SizedBox(
                  height: 20,
                ),
                Text(
                  controller.topicsModel!.data![i].question!,
                  style: skranjiRegular(
                      color: DynamicColors.whiteColor, fontSize: 18),
                ),
                SizedBox(
                  height: 20,
                ),
                GetBuilder<IntroController>(builder: (controller) {
                  if (controller.topicsModel == null) {
                    return Padding(
                      padding: EdgeInsets.only(top: Utils.height(context) / 3),
                      child: LoaderClass(),
                    );
                  } else if (controller.topicsModel!.data!.isEmpty) {
                    return Padding(
                      padding: EdgeInsets.only(top: Utils.height(context) / 3),
                      child: EmptyData(),
                    );
                  }
                  return ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount:
                          controller.topicsModel!.data![i].answers!.length,
                      itemBuilder: (context, index) {
                        Answer data =
                            controller.topicsModel!.data![i].answers![index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: GestureDetector(
                            onTap: () {
                              data.isSelected!.value = !data.isSelected!.value;
                            },
                            child: Obx(() {
                              return Container(
                                decoration: BoxDecoration(
                                  color: data.isSelected!.value == true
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
                                      color: data.isSelected!.value == true
                                          ? DynamicColors.buttonLightColor
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: data.image == null
                                        ? Text(
                                            data.answer ?? "",
                                            style: skranjiRegular(
                                                color: DynamicColors.black,
                                                fontSize: 14),
                                          )
                                        : Row(
                                            children: [
                                              CachedNetworkImage(
                                                imageUrl: data.image!,
                                                height: 30,
                                              ),
                                              SizedBox(
                                                width: 10,
                                              ),
                                              Text(
                                                data.answer ?? "",
                                                style: skranjiRegular(
                                                    color: DynamicColors.black,
                                                    fontSize: 14),
                                              ),
                                            ],
                                          ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        );
                      });
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
