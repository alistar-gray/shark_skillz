import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:fluttericon/modern_pictograms_icons.dart';
import 'package:get/get.dart';

import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/textField.dart';
import 'package:sharkSkills/Credentials/controller/credentialController.dart';
import 'package:sharkSkills/Routes/app_pages.dart';

class ForgotPassword extends StatelessWidget {
  ForgotPassword({super.key});

  final CredentialController controller = Get.find();
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            image: DecorationImage(fit: BoxFit.cover,image: Svg("assets/background.svg"))),
        child: Scaffold(
          backgroundColor: Colors.transparent,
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
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 20,),
                    Text(
                      "Forget Password",

                      style: skranjiRegular(
                          color: DynamicColors.whiteColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 22),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 10,),
                    Text(
                        "Please enter your email",
                        style: skranjiRegular(
                            fontSize: 12, color: DynamicColors.whiteColor)),
                    SizedBox(height: 50,),

                    CustomTextField(
                      controller: controller.forgotEmailController,
                      mainPadding: EdgeInsets.zero,
                      padding: EdgeInsets.only(top: 12),
                      hint: "Email",
                      textCapitalization: TextCapitalization.none,
                      isUnderLineBorder: false,
                      isEmail: true,
                      prefixIcon: Icon(
                        ModernPictograms.mail, color: Colors.grey,),
                      validationError: "Email",
                    ),

                    SizedBox(height: 30,),

                    CustomButton(
                      text: "Send",
                      isLong: true,
                      onTap: () {
                        if(formKey.currentState!.validate()){
                          controller.resendOtp("forget_otp",
                              email: controller.forgotEmailController.text,fromReset: true);
                        }
                      },
                      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                      borderColor: Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      style: skranjiBold(
                          color: DynamicColors.buttonSecondaryColor, fontSize: 15),
                    ),


                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
