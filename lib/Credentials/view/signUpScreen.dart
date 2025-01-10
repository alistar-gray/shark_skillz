import 'dart:io';
import 'package:bot_toast/bot_toast.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:fluttericon/font_awesome5_icons.dart';
import 'package:fluttericon/modern_pictograms_icons.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/textField.dart';
import 'package:sharkSkills/Credentials/controller/credentialController.dart';
import 'package:sharkSkills/Routes/app_pages.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final CredentialController controller = Get.find();
  RxBool isPassword = true.obs;
  RxBool isConfirmPassword = true.obs;
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.cover, image: Svg("assets/background.svg"))),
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
                      "Register",
                      style: skranjiRegular(
                          color: DynamicColors.whiteColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 22),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    GestureDetector(
                      onTap: () {
                        bottomSheet(context);
                      },
                      child: Stack(
                        alignment: Alignment(-0.5, 1),
                        children: [
                          Align(
                            alignment: Alignment(-1, 1),
                            child: Container(
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: DynamicColors.buttonColor,
                                      width: 2)),
                              child: Padding(
                                padding: const EdgeInsets.all(3),
                                child: Obx(() {
                                  return Container(
                                    width: 80,
                                    height: 80,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        image: DecorationImage(
                                            fit: BoxFit.cover,
                                            image: controller.file.value!.path
                                                    .contains("http")
                                                ? CachedNetworkImageProvider(
                                                    controller.file.value!.path)
                                                : FileImage(File(controller
                                                    .file
                                                    .value!
                                                    .path)) as ImageProvider)),
                                  );
                                }),
                              ),
                            ),
                          ),
                          Align(
                              alignment: Alignment(-0.5, 1),
                              child: Icon(
                                Icons.camera_alt,
                                color: DynamicColors.buttonSecondaryColor,
                              )),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    RichText(
                      text: TextSpan(children: [
                        TextSpan(
                            text: "Please sign up to connect with ",
                            style: skranjiRegular(
                                fontSize: 12, color: DynamicColors.whiteColor)),
                        TextSpan(
                            text: "Professionals",
                            style: skranjiRegular(
                                fontWeight: FontWeight.bold,
                                color: DynamicColors.buttonSecondaryColor,
                                fontSize: 12)),
                      ]),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    CustomTextField(
                      controller: controller.signUpNameController,
                      mainPadding: EdgeInsets.zero,
                      padding: EdgeInsets.only(top: 12),
                      hint: "Name",
                      textCapitalization: TextCapitalization.none,
                      isUnderLineBorder: false,
                      prefixIcon: Icon(
                        ModernPictograms.user,
                        color: Colors.grey,
                      ),
                      validationError: "Name",
                    ),

                    SizedBox(
                      height: 20,
                    ),
                    CustomTextField(
                      controller: controller.signUpEmailController,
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
                    CustomTextField(
                      controller: controller.countryController,
                      mainPadding: EdgeInsets.zero,
                      padding: EdgeInsets.only(top: 12),
                      hint: "Country",
                      textCapitalization: TextCapitalization.none,
                      isUnderLineBorder: false,
                      onTap: () {
                        showCountryPicker(
                          context: context,
                          //Optional.  Can be used to exclude(remove) one ore more country from the countries list (optional).
                          // favorite: <String>['FR'],
                          //Optional. Shows phone code before the country name.
                          showPhoneCode: true,
                          onSelect: (Country country) {
                            print('Select country: ${country.displayName}');
                            controller.countryController.text = country.name;
                            controller.flagController.text =
                                country.countryCode;
                          },
                          upperWidget: Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 10,
                                ),
                                AppBarLeading(),
                                SizedBox(
                                  height: 20,
                                ),
                                Text(
                                  "Choose Location",
                                  style: josefRegular(
                                      color: Colors.black, fontSize: 22),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                              ],
                            ),
                          ),

                          // Optional. Sets the theme for the country list picker.
                          countryListTheme: CountryListThemeData(
                            // Optional. Sets the border radius for the bottomsheet.
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(40.0),
                              topRight: Radius.circular(40.0),
                            ),
                            // Optional. Styles the search field.
                            inputDecoration: InputDecoration(
                              hintText: 'Search Countries',
                              hintStyle: josefRegular(
                                  color: DynamicColors.textColorGrey),
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color:
                                      const Color(0xFF8C98A8).withOpacity(0.2),
                                ),
                              ),
                            ),
                            // Optional. Styles the text in the search field
                            searchTextStyle: TextStyle(
                              color: Colors.blue,
                              fontSize: 18,
                            ),
                          ),
                        );
                      },
                      readOnly: true,
                      prefixIcon: Icon(
                        ModernPictograms.location,
                        color: Colors.grey,
                      ),
                      suffixIcon: InkWell(
                        child: Icon(
                          Icons.my_location,
                          size: 18,
                          color: Colors.grey,
                        ),
                      ),
                      validationError: "country",
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Obx(() {
                      return CustomTextField(
                        controller: controller.signUpPasswordController,
                        mainPadding: EdgeInsets.zero,
                        padding: EdgeInsets.only(top: 12),
                        hint: "Password",
                        onChanged: validatePassword,
                        textCapitalization: TextCapitalization.none,
                        isUnderLineBorder: false,
                        // validator: (value){
                        //   return validatePassword(value);
                        // },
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
                    Obx(() {
                      return CustomTextField(
                        controller: controller.signUpConfirmPasswordController,
                        mainPadding: EdgeInsets.zero,
                        padding: EdgeInsets.only(top: 12),
                        hint: "Confirm Password",
                        textCapitalization: TextCapitalization.none,
                        isUnderLineBorder: false,
                        isConfirmPassword: true,
                        obscureText: isConfirmPassword.value,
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
                          ModernPictograms.lock,
                          color: Colors.grey,
                        ),
                        validationError: "Confirm Password",
                      );
                    }),
                    SizedBox(
                      height: 5,
                    ),
                    Obx(() {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          passwordValidation(_colorsCheck[0].value,
                              "Must contain capital letter"),
                          passwordValidation(
                              _colorsCheck[1].value, "Must have 8 letters"),
                          passwordValidation(_colorsCheck[2].value,
                              "Must contain special character"),
                          passwordValidation(
                              _colorsCheck[3].value, "Must contain number"),
                        ],
                      );
                    }),
                    SizedBox(
                      height: 5,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    // Obx(() {
                    //   return GFCheckboxListTile(
                    //     padding: EdgeInsets.zero,
                    //     margin: EdgeInsets.zero,
                    //     size: 25,
                    //
                    //     position: GFPosition.start,
                    //     value: checkBox.value,
                    //     onChanged: (value) {
                    //       checkBox.value = value;
                    //     },
                    //     title: RichText(
                    //       text: TextSpan(children: [
                    //         TextSpan(
                    //             text: "By signing up in to",
                    //             style: skranjiRegular(
                    //                 fontSize: 12,
                    //                 color: DynamicColors.whiteColor)),
                    //         TextSpan(
                    //             text: " SharkSkillz ",
                    //             style: skranjiRegular(
                    //                 fontWeight: FontWeight.bold,
                    //                 color: DynamicColors.buttonPrimaryColor,
                    //                 fontSize: 12)),
                    //         TextSpan(
                    //             text: "you agree to our\n",
                    //             style: skranjiRegular(
                    //                 fontSize: 12,
                    //                 color: DynamicColors.whiteColor)),
                    //
                    //         TextSpan(
                    //             text: "Terms and Conditions",
                    //             recognizer: TapGestureRecognizer()
                    //               ..onTap = () => print('Tap Here onTap'),
                    //             style: skranjiRegular(
                    //                 fontWeight: FontWeight.bold,
                    //                 color: DynamicColors.buttonSecondaryColor,
                    //                 fontSize: 12)),
                    //       ]),
                    //     ),
                    //   );
                    // }),

                    Row(
                      children: [
                        Flexible(
                          child: Obx(() {
                            return Checkbox(
                                value: controller.checkBox.value,
                                activeColor: Colors.white,
                                checkColor: Colors.black,
                                // fillColor: Colors.white,
                                onChanged: (value) {
                                  controller.checkBox.value = value!;
                                });
                          }),
                        ),
                        Expanded(
                          flex: 9,
                          child: RichText(
                            text: TextSpan(children: [
                              TextSpan(
                                  text: "By signing up in to",
                                  style: skranjiRegular(
                                      fontSize: 12,
                                      color: DynamicColors.whiteColor)),
                              TextSpan(
                                  text: " SharkSkillz ",
                                  style: skranjiRegular(
                                      fontWeight: FontWeight.bold,
                                      color: DynamicColors.buttonPrimaryColor,
                                      fontSize: 12)),
                              TextSpan(
                                  text: "you agree to our\n",
                                  style: skranjiRegular(
                                      fontSize: 12,
                                      color: DynamicColors.whiteColor)),
                              TextSpan(
                                  text: "Terms and Conditions",
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () => print('Tap Here onTap'),
                                  style: skranjiRegular(
                                      fontWeight: FontWeight.bold,
                                      color: DynamicColors.buttonSecondaryColor,
                                      fontSize: 12)),
                            ]),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: 20,
                    ),
                    CustomButton(
                      text: "Create",
                      isLong: true,
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          if (controller.checkBox.value == true) {
                            controller.signingUp(
                                isSocialSignIn: false, socialType: "app");
                          } else {
                            BotToast.showText(
                                text:
                                    "Please agree to our terms and conditions");
                          }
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
                        await controller.googleSignInOntap();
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
                        await controller.facebookSignInOnTap();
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
                    if (Platform.isIOS)
                      SizedBox(
                        height: 20,
                      ),
                    if (Platform.isIOS)
                      GestureDetector(
                        onTap: () async {
                          await controller.signInWithApple();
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
                                "assets/socialIcons/apple.svg",
                                height: 30,
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              Text("Continue with Apple",
                                  style: skranjiRegular(
                                      fontSize: 14,
                                      color: DynamicColors.black)),
                            ],
                          ),
                        ),
                      ),
                    SizedBox(
                      height: 20,
                    ),
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          Get.toNamed(Routes.loginScreen);
                        },
                        child: RichText(
                          text: TextSpan(children: [
                            TextSpan(
                                text: "Already have an account? ",
                                style: skranjiRegular(
                                    fontSize: 12,
                                    color: DynamicColors.whiteColor)),
                            TextSpan(
                                text: "Login!",
                                style: skranjiRegular(
                                    fontWeight: FontWeight.bold,
                                    color: DynamicColors.buttonSecondaryColor,
                                    fontSize: 12)),
                          ]),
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

  bottomSheet(context) {
    showModalBottomSheet(
        backgroundColor: DynamicColors.buttonSecondaryColor,
        context: context,
        builder: (BuildContext abc) {
          return Container(
            decoration: BoxDecoration(),
            child: Wrap(
              children: [
                ListTile(
                  onTap: () async {
                    Navigator.of(context).pop();
                    controller.imgFromCamera(context, ImageSource.camera);
                    // await
                    // Get.back();
                  },
                  leading: Icon(
                    Icons.camera_alt,
                    color: DynamicColors.primaryColor,
                  ),
                  title: Text(
                    'Camera',
                    style: skranjiRegular(
                        fontSize: 16.0, color: DynamicColors.primaryColor),
                  ),
                ),
                ListTile(
                  onTap: () {
                    Navigator.of(context).pop();
                    controller.imgFromCamera(context, ImageSource.gallery);
                  },
                  leading: Icon(
                    Icons.image,
                    color: DynamicColors.primaryColor,
                  ),
                  title: Text(
                    'Gallery',
                    style: skranjiRegular(
                        fontSize: 16.0, color: DynamicColors.primaryColor),
                  ),
                ),
                ListTile(
                  onTap: () {
                    Get.back();
                  },
                  leading: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: DynamicColors.primaryColor),
                    ),
                    child: Icon(
                      Icons.close,
                      color: DynamicColors.primaryColor,
                    ),
                  ),
                  title: Text(
                    'Cancel',
                    style: skranjiRegular(
                        fontSize: 16.0, color: DynamicColors.primaryColor),
                  ),
                ),
              ],
            ),
          );
        });
  }

  final List<RxBool> _colorsCheck = [
    false.obs,
    false.obs,
    false.obs,
    false.obs
  ];

  Widget passwordValidation(bool check, String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            flex: 1,
            child: check == false
                ? Icon(
                    Icons.close_rounded,
                    color: DynamicColors.liveColor,
                    size: 15,
                  )
                : Icon(
                    Icons.check,
                    color: Colors.green.withOpacity(1),
                    size: 15,
                  )),
        SizedBox(
          width: 5,
        ),
        Expanded(
            flex: 10,
            child: Text(
              text,
              style: skranjiRegular(
                fontSize: 16.0,
                color: check == false
                    ? DynamicColors.liveColor
                    : Colors.green.withOpacity(1),
              ),
            ))
      ],
    );
  }

  passwordConfirmation(String value) {
    if (controller.signUpPasswordController.text ==
        controller.signUpConfirmPasswordController.text) {
      return null;
    } else {
      return "Password doesn't match";
    }
  }

  // ignore: missing_return
  validatePassword(String value) {
    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
    RegExp regex = RegExp(pattern);
    print(value);
    if (value.isEmpty) {
      _colorsCheck[0].value = false;
      _colorsCheck[1].value = false;
      _colorsCheck[2].value = false;
      _colorsCheck[3].value = false;
      return "Enter your password";
    } else {
      if (RegExp(r'[0-9]').hasMatch(value)) {
        _colorsCheck[3].value = true;
      } else {
        _colorsCheck[3].value = false;
      }

      if (RegExp(r'[!@#<>?":_`$~;[\]\\|=+)(*&^%\s-]').hasMatch(value)) {
        _colorsCheck[2].value = true;
      } else {
        _colorsCheck[2].value = false;
        // return 'Special letter is missing';
      }

      if (RegExp(r'([A-Z])').hasMatch(value)) {
        _colorsCheck[0].value = true;
      } else {
        _colorsCheck[0].value = false;
        // return 'Capital letter is missing';
      }
      if (RegExp(r'.{8,}').hasMatch(value)) {
        _colorsCheck[1].value = true;
      } else {
        _colorsCheck[1].value = false;
        // return 'Please enter at least 8 characters';
      }
      if (!regex.hasMatch(value)) {
        return "Invalid Password";
      }
    }
    controller.update();
    return null;
  }
}
