import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Color.dart';

class AppBarLeading extends StatelessWidget {
  const AppBarLeading({super.key,this.onTap});
 final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: GestureDetector(
        onTap:onTap?? (){
          Get.back();
        },
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              gradient: LinearGradient(
                colors: [
                  DynamicColors.buttonPrimaryColor,
                  DynamicColors.buttonSecondaryColor,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              )),
          child: Padding(
            padding: const EdgeInsets.only(top: 2, left: 2 ,right: 2, bottom: 4),
            child: Container(
              decoration: BoxDecoration(
                color: DynamicColors.buttonColor,
                borderRadius: BorderRadius.circular(5)
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Icon(
                  Icons.arrow_back_ios_new_sharp,
                  color: DynamicColors.buttonSecondaryColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
