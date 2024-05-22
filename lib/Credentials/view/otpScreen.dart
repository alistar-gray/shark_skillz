import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:fluttericon/modern_pictograms_icons.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart';

import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/textField.dart';
import 'package:sharkSkills/Credentials/controller/credentialController.dart';
import 'package:sharkSkills/Routes/app_pages.dart';

class OTPScreen extends StatelessWidget {
  OTPScreen({super.key});

  final CredentialController controller = Get.find();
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20,),
                  Text(
                    "Enter OTP code",

                    style: skranjiRegular(
                        color: DynamicColors.whiteColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 22),
                    textAlign: TextAlign.center,
                  ),


                  SizedBox(height: 50,),
                  svg.SvgPicture.asset("assets/otp.svg"),


                  SizedBox(height: 50,),
                  Text(
                    "Please enter 4 digit code sent to you",

                    style: skranjiRegular(
                        color: DynamicColors.whiteColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 14),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 15,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: OTPTextField(
                      color: DynamicColors.primaryColor.withOpacity(0.7),

                      length: 4,
                      width: MediaQuery.of(context).size.width,
                      fieldWidth: 45,

                      style: skranjiRegular(fontSize: 17),
                      textFieldAlignment: MainAxisAlignment.spaceAround,
                      fieldStyle: FieldStyle.box,
                      onCompleted: (pin) {
                        print("Completed: $pin");
                      },
                    ),
                  ),
                  SizedBox(height: 30,),
              RichText(
                text: TextSpan(children: [
                  TextSpan(
                      text: "Didn’t received OTP? ",
                      style: skranjiRegular(
                          fontSize: 14, color: DynamicColors.whiteColor)),
                  TextSpan(
                      text: "Send Again!",
                      style: skranjiRegular(
                          fontWeight: FontWeight.bold,
                          color: DynamicColors.buttonSecondaryColor,
                          fontSize: 14)),
                ])),
                  SizedBox(height: 30,),

                  CustomButton(
                    text: "Verify",
                    isLong: true,
                    onTap: () {
                      Get.toNamed(Routes.resetPassword);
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
        ));
  }
}
