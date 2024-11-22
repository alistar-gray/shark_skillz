import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:fluttericon/font_awesome5_icons.dart';
import 'package:fluttericon/modern_pictograms_icons.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;

import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/textField.dart';
import 'package:sharkSkills/Credentials/controller/credentialController.dart';
import 'package:sharkSkills/Routes/app_pages.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final CredentialController controller = Get.find();
  RxBool isPassword = true.obs;
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.cover, image: Svg("assets/background.svg"))),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.only(bottom: 18.0),
            child: SizedBox(
              height: 40,
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: RichText(
                    text: TextSpan(children: [
                      TextSpan(
                          text: "Don't have an account? ",
                          style: skranjiRegular(
                              fontSize: 12, color: DynamicColors.whiteColor)),
                      TextSpan(
                          text: "Sign up!",
                          style: skranjiRegular(
                              fontWeight: FontWeight.bold,
                              color: DynamicColors.buttonSecondaryColor,
                              fontSize: 12)),
                    ]),
                  ),
                ),
              ),
            ),
          ),
          appBar: AppBar(
            leadingWidth: 50,
            leading: Padding(
              padding: const EdgeInsets.only(left: 10, bottom: 5, top: 5),
              child: AppBarLeading(),
            ),
            backgroundColor: Colors.transparent,
            automaticallyImplyLeading: false,
            elevation: 0,
          ),
          body: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Login",
                      style: skranjiRegular(
                          color: DynamicColors.whiteColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 22),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text("Please login to your account",
                        style: skranjiRegular(
                            fontSize: 12, color: DynamicColors.whiteColor)),
                    SizedBox(
                      height: 20,
                    ),
                    CustomTextField(
                      controller: controller.signInEmailController,
                      mainPadding: EdgeInsets.zero,
                      padding: EdgeInsets.only(top: 12),
                      hint: "Email",
                      textCapitalization: TextCapitalization.none,
                      isUnderLineBorder: false,
                      isEmail: true,
                      prefixIcon: Icon(
                        ModernPictograms.mail,
                        color: Colors.grey,
                      ),
                      validationError: "Email",
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Obx(() {
                      return CustomTextField(
                        controller: controller.signInPasswordController,
                        mainPadding: EdgeInsets.zero,
                        padding: EdgeInsets.only(top: 12),
                        hint: "Password",
                        textCapitalization: TextCapitalization.none,
                        isUnderLineBorder: false,
                        obscureText: isPassword.value,
                        prefixIcon: Icon(
                          ModernPictograms.lock,
                          color: Colors.grey,
                        ),
                        suffixIcon: InkWell(
                          onTap: () {
                            isPassword.value = !isPassword.value;
                          },
                          child: Icon(
                            isPassword.value == true
                                ? FontAwesome5.eye_slash
                                : FontAwesome5.eye,
                            size: 18,
                            color: Colors.grey,
                          ),
                        ),
                        validationError: "Password",
                      );
                    }),
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        Spacer(),
                        GestureDetector(
                          onTap: () {
                            Get.toNamed(Routes.forgotPassword);
                          },
                          child: Text("Forgot Password?",
                              style: skranjiRegular(
                                  fontSize: 12,
                                  color: DynamicColors.buttonSecondaryColor)),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    CustomButton(
                      text: "Login",
                      isLong: true,
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          controller.login();
                        }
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
                      height: 20,
                    ),
                    Row(
                      children: [
                        Expanded(child: Divider()),
                        Text(" OR ",
                            style: skranjiRegular(
                                fontSize: 12, color: DynamicColors.whiteColor)),
                        Expanded(child: Divider()),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    GestureDetector(
                      onTap: () async {
                        await controller.googleSignInOntap(fromLogin: true);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                            color: DynamicColors.buttonLightColor,
                            borderRadius: BorderRadius.circular(10)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            svg.SvgPicture.asset(
                              "assets/socialIcons/google.svg",
                              height: 30,
                            ),
                            SizedBox(
                              width: 20,
                            ),
                            Text("Continue with Google",
                                style: skranjiRegular(
                                    fontSize: 14, color: DynamicColors.black)),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    GestureDetector(
                      onTap: () async {
                        await controller.facebookSignInOnTap(fromLogin: true);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                            color: DynamicColors.buttonLightColor,
                            borderRadius: BorderRadius.circular(10)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            svg.SvgPicture.asset(
                              "assets/socialIcons/fb.svg",
                              height: 30,
                            ),
                            SizedBox(
                              width: 20,
                            ),
                            Text("Continue with Facebook",
                                style: skranjiRegular(
                                    fontSize: 14, color: DynamicColors.black)),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
