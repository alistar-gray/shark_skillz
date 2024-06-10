import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:fluttericon/font_awesome5_icons.dart';
import 'package:fluttericon/modern_pictograms_icons.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';

import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/textField.dart';
import 'package:sharkSkills/Credentials/controller/credentialController.dart';

class ResetPassword extends StatelessWidget {
  ResetPassword({super.key});

  final CredentialController controller = Get.find();
  RxBool isPassword = true.obs;
  RxBool isConfirmPassword = true.obs;
  String? otp;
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
                      "Reset Password",

                      style: skranjiRegular(
                          color: DynamicColors.whiteColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 22),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 10,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                          "Your new password must be different from the old password",
                         textAlign: TextAlign.center,
                          style: skranjiRegular(
                              fontSize: 12, color: DynamicColors.whiteColor)),
                    ),
                    SizedBox(height: 50,),
                    OTPTextField(
                      color: DynamicColors.primaryColor.withOpacity(0.7),
                      controller: controller.controller,
                      length: 4,
                      width: MediaQuery.of(context).size.width,
                      fieldWidth: 45,

                      style: skranjiRegular(fontSize: 17),
                      textFieldAlignment: MainAxisAlignment.spaceAround,
                      fieldStyle: FieldStyle.box,
                      onCompleted: (pin) {
                        otp = pin;
                      },
                    ),
                    SizedBox(height: 20,),
                    Obx(() {
                      return CustomTextField(
                        controller: controller.resetPasswordController,
                        mainPadding: EdgeInsets.zero,
                        padding: EdgeInsets.only(top: 12),
                        hint: "Password",
                        textCapitalization: TextCapitalization.none,
                        isUnderLineBorder: false,
                        obscureText: isPassword.value,
                        prefixIcon: Icon(
                          ModernPictograms.lock, color: Colors.grey,),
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

                    SizedBox(height: 20,),
                    Obx(() {
                      return CustomTextField(
                        controller: controller.resetConfirmPasswordController,
                        mainPadding: EdgeInsets.zero,
                        padding: EdgeInsets.only(top: 12),
                        hint: "Confirm Password",
                        obscureText: isConfirmPassword.value,
                        textCapitalization: TextCapitalization.none,
                        isUnderLineBorder: false,
                        isConfirmPasswordReset: true,
                        suffixIcon: InkWell(
                          onTap: () {
                            isConfirmPassword.value = !isConfirmPassword.value;
                          },
                          child: Icon(
                            isConfirmPassword.value == true
                                ? FontAwesome5.eye_slash
                                : FontAwesome5.eye,
                            size: 18,
                            color: Colors.grey,
                          ),
                        ),
                        prefixIcon: Icon(
                          ModernPictograms.lock, color: Colors.grey,),
                        validationError: "Confirm Password",
                      );
                    }),


                    SizedBox(height: 30,),

                    CustomButton(
                      text: "Reset Password",
                      isLong: true,
                      onTap: () {

                        if(formKey.currentState!.validate()){
                          if(otp != null){
                            controller.resetPassword(otp);
                          }else{
                            BotToast.showText(text: "OTP is empty");
                          }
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
