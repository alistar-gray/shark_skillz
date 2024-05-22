import 'package:flutter/material.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/dashboard/view/ocean.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;

class Shop extends StatelessWidget {
  Shop({super.key});

  final List<ShopModel> list = [
    ShopModel(
      price: "\$0.99",
      title: "50 Coins"
    ),
    ShopModel(
      price: "\$2.49",
      title: "150 Coins"
    ),
    ShopModel(
      price: "\$3.49",
      title: "250 Coins"
    ),
    ShopModel(
      price: "\$5.49",
      title: "400 Coins"
    ),
    ShopModel(
      price: "\$7.99",
      title: "1000 Coins"
    ),
  ];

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
            centerTitle: true,
            title: Text(
              "Shop",
              style: josefRegular(),
            ),
            backgroundColor: Colors.transparent,
            automaticallyImplyLeading: false,
            elevation: 20,
            actions: [
              CoinWidget(color:DynamicColors.buttonColor),
              SizedBox(width: 10,),
            ],
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20,),
                  Text(
                    "Purchase Coins",
                    style: josefRegular(),
                  ),
                  SizedBox(height: 20,),
                  ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: list.length,
                      itemBuilder: (context,index){
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: CustomContainer(
                            color:  DynamicColors.whiteColor,
                            buttonPrimaryColor: DynamicColors.buttonColor,
                            buttonSecondaryColor:  DynamicColors.buttonColor,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              child: Row(
                                children: [
                                  svg.SvgPicture.asset(
                                    "assets/achievement/ach2.svg",
                                    height: 80,
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        list[index].title,
                                        style: josefRegular(
                                            color:DynamicColors.black, fontSize: 14),
                                      ),
                                      SizedBox(height: 10,),
                                      Text(
                                        list[index].price,
                                        style: josefRegular(
                                            color:DynamicColors.black, fontSize: 14),
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  CustomButton(
                                    text: "Buy",
                                    isLong: false,
                                    onTap: () {
                                    },
                                    padding: EdgeInsets.symmetric(vertical: 6, horizontal: 40),
                                    borderColor: Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    style: skranjiBold(
                                        color: DynamicColors.buttonSecondaryColor, fontSize: 15),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      })
                ],
              ),
            ),
          ),
        ));
  }
}

class ShopModel{
  String title;
  String price;
  ShopModel({
    required this.title,
    required this.price,
});
}
