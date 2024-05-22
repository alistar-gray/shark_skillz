import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/utils.dart';

class AchievementProgress extends StatelessWidget {
  AchievementProgress({super.key});
  String name = Get.arguments["name"];
  String image = Get.arguments["image"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColorDark,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: IconButton(icon: Icon(Icons.close,color: Colors.white,),onPressed: (){
          Get.back();
        },),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(image,height: Utils.height(context)/4,),
            SizedBox(height: 5,),
            Text(name,style: josefRegular(color: Colors.white,fontSize: 25),),
            SizedBox(height: 40,),
            Text("Finish $name challenge to unlock this achievement",textAlign: TextAlign.center,style: josefRegular(color: Colors.white),),

            SizedBox(height: 20,),
            Row(
              children: [
                Expanded(
                    flex: 10,
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: SvgPicture.asset("assets/progress.svg"))),
                SizedBox(width: 10,),
                Expanded(
                    flex: 2,
                    child: Text("0/1",style: josefRegular(color: Colors.white),))
              ],
            ),

          ],
        ),
      ),
    );
  }
}
