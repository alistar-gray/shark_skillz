import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/intro/iconsModel.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;

class SwitchOcean extends StatelessWidget {
  SwitchOcean({super.key});
  List<IconsModel> list = [
    IconsModel(
        image: "assets/smallIcons/business.svg",
        title: "Business & Money Skillz",
        progress: 30,
        percent: "30%",
        isSelected: true.obs),
    IconsModel(
        image: "assets/smallIcons/ai.svg",
        title: "A.I Skillz",
        isSelected: false.obs),
    IconsModel(
        image: "assets/smallIcons/stock.svg",
        title: "Stocks & Trading Skillz",
        isSelected: false.obs),
    IconsModel(
        image: "assets/smallIcons/money.svg",
        title: "Money & Finance Skillz",
        isSelected: false.obs),
    IconsModel(
        image: "assets/smallIcons/realWorld.svg",
        title: "Real World Skillz",
        isSelected: false.obs),
    IconsModel(
        image: "assets/smallIcons/skills.svg",
        title: "Business Skillz",
        isSelected: false.obs),
    IconsModel(
        image: "assets/smallIcons/nft.svg",
        title: "Crypto and NFT Skillz",
        isSelected: false.obs),
    IconsModel(
        image: "assets/smallIcons/btc.svg",
        title: "Bitcoin Skillz",
        isSelected: false.obs),
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                  topRight: Radius.circular(30), topLeft: Radius.circular(30)),
              gradient: LinearGradient(
                colors: [
                  DynamicColors.secondaryColorLight,
                  DynamicColors.primaryColor,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              )),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  Text(
                    "Select Ocean",
                    style:
                        josefRegular(color: DynamicColors.whiteColor, fontSize: 14),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: list.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(
                              bottom: 10, left: 10, right: 10),
                          child: CustomContainer(
                            color: DynamicColors.whiteColor,
                            buttonPrimaryColor: DynamicColors.buttonColor,
                            buttonSecondaryColor: DynamicColors.buttonColor,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              child: Row(
                                children: [
                                  svg.SvgPicture.asset(
                                    list[index].image,
                                    height: 50,
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  SizedBox(
                                    width: Utils.width(context) / 1.55,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          list[index].title,
                                          style: skranjiRegular(
                                              color: DynamicColors.black,
                                              fontSize: 14),
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Row(
                                          children: [
                                            list[index].isSelected.value == false
                                                ? Row(
                                                    children: [
                                                      Text(
                                                        "${list[index].difficulty} . ",
                                                        style: skranjiRegular(
                                                            color: DynamicColors
                                                                .textColorGrey,
                                                            fontSize: 9),
                                                      ),
                                                      Icon(
                                                        Icons.watch_later_outlined,
                                                        color: list[index]
                                                                    .isSelected
                                                                    .value ==
                                                                true
                                                            ? DynamicColors
                                                                .whiteColor
                                                            : DynamicColors
                                                                .textColorGrey,
                                                        size: 15,
                                                      ),
                                                      Text(list[index].time,
                                                          style: skranjiRegular(
                                                              color: DynamicColors
                                                                      .textColorGrey,
                                                              fontSize: 9)),
                                                    ],
                                                  )
                                                : SizedBox(
                                                    width:
                                                        Utils.width(context) / 1.55,
                                                    child: Row(
                                                      children: [
                                                        Flexible(
                                                          flex: 3,
                                                          child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(30),
                                                            child:
                                                                LinearProgressIndicator(
                                                              color: DynamicColors
                                                                  .buttonColor,
                                                              backgroundColor:
                                                                  Colors.grey,
                                                              minHeight: 8,
                                                              value: (list[index]
                                                                      .progress /
                                                                  100),
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: 5,
                                                        ),
                                                        Flexible(
                                                          flex: 3,
                                                          child: Text(
                                                            "${list[index].percent} complete",
                                                            style: skranjiRegular(
                                                                color: DynamicColors
                                                                    .black,
                                                                fontSize: 9),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: 5,
                                                        ),
                                                        Flexible(
                                                          flex: 2,
                                                          child: Row(
                                                            children: [
                                                              Icon(
                                                                Icons
                                                                    .watch_later_outlined,
                                                                color: DynamicColors
                                                                        .textColorGrey,
                                                                size: 15,
                                                              ),
                                                              Text(list[index].time,
                                                                  style: skranjiRegular(
                                                                      color: DynamicColors
                                                                              .textColorGrey,
                                                                      fontSize: 9)),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
