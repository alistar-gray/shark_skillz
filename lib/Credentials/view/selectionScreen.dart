import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Credentials/controller/credentialController.dart';
import 'package:sharkSkills/Routes/app_pages.dart';

class SelectionScreen extends StatelessWidget {
  SelectionScreen({super.key});
  final CredentialController controller = Get.find();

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
              Spacer(),
              Image.asset("assets/gifs/jumping.gif"),
              Spacer(),
              CustomButton(
                text: "Register",
                isLong: true,
                onTap: () {
                  Api.singleton.sp.write("guest", false);
                  Get.toNamed(Routes.signUpScreen);
                },
                color: DynamicColors.buttonLightColor,
                buttonPrimaryColor: DynamicColors.buttonColor,
                buttonSecondaryColor: DynamicColors.buttonColor,
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                borderColor: Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                style:
                    skranjiBold(color: DynamicColors.buttonColor, fontSize: 15),
              ),
              SizedBox(
                height: 10,
              ),
              CustomButton(
                text: "Login",
                isLong: true,
                onTap: () {
                  Get.toNamed(Routes.loginScreen);
                },
                color: DynamicColors.buttonLightColor,
                buttonPrimaryColor: DynamicColors.buttonColor,
                buttonSecondaryColor: DynamicColors.buttonColor,
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                borderColor: Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                style:
                    skranjiBold(color: DynamicColors.buttonColor, fontSize: 15),
              ),
              SizedBox(
                height: 10,
              ),
              CustomButton(
                text: "Guest User",
                isLong: true,
                onTap: () {
                  Api.singleton.sp.write("guest", true);
                  controller.guestSignUp();
                },
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                borderColor: Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                style: skranjiBold(
                    color: DynamicColors.buttonSecondaryColor, fontSize: 15),
              ),
              SizedBox(
                height: 30,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
