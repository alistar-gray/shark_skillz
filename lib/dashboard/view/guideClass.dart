import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/CustomAlert.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Routes/app_pages.dart';

class GuideClass extends StatelessWidget {
  GuideClass({super.key});

  final List<GuideModel> list = [
    GuideModel(title:"Challenges",onTap: (){},description: loremIpsumString,description2: loremIpsumString2),
    GuideModel(title:"Quest",onTap: (){},description: loremIpsumString,description2: loremIpsumString2),
    GuideModel(title:"Oceans",onTap: (){},description: loremIpsumString,description2: loremIpsumString2),
    GuideModel(title:"Stages",onTap: (){},description: loremIpsumString,description2: loremIpsumString2),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Utils.height(context),
      width: Utils.width(context),
      decoration: BoxDecoration(
          image:  DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage("assets/gifs/background.gif"))),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          flexibleSpace: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
              child: Container(
                color: Colors.transparent,
              ),
            ),
          ),
          leadingWidth: 50,
          leading: Padding(
            padding: const EdgeInsets.only(left: 10, bottom: 5, top: 5),
            child: AppBarLeading(),
          ),
          centerTitle: true,
          title: Text(
            "Guide",
            style: josefRegular(),
          ),
          backgroundColor: Colors.white10,
          automaticallyImplyLeading: false,
          elevation: 20,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20,),
                Center(
                  child: Image.asset(
                    "assets/gifs/jumping.gif",
                    height: 150,
                  ),
                ),
                SizedBox(height: 20,),
                Text(
                 "How to use?",
                  style: skranjiBold(color: Colors.white),
                ),
                SizedBox(height: 10,),
                Text(
                 "These are the guides where you can learn to use SharkSkillz",
                  style: skranjiRegular(color: Colors.white,fontSize: 14),
                ),
                SizedBox(height: 20,),
                ListView.builder(
                    shrinkWrap: true,
                    itemCount: list.length,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context,index){
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: CustomButton(
                      isLong: true,
                      onTap: (){
                        Get.toNamed(Routes.guideDetails,arguments: {
                          "data":list[index]
                        });
                      },

                      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                      borderColor: Colors.transparent,
                      buttonPrimaryColor:  Colors.grey,
                      buttonSecondaryColor: Colors.grey,
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      style: skranjiBold(
                          color: DynamicColors.buttonSecondaryColor, fontSize: 15),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          children: [
                            Text(
                              list[index].title,
                              style: skranjiRegular(color: Colors.black,fontSize: 14),
                            ),
                            Spacer(),
                            AppBarLeading(
                              icon: Icons.arrow_forward_ios_outlined,

                            )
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
    );
  }
}

class GuideModel{
  String title;
  String description;
  String description2;
  VoidCallback onTap;
  GuideModel({
    required this.title,
    required this.onTap,
    required this.description,
    required this.description2,
});
}
