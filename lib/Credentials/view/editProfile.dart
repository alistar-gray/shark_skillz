import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;
import 'package:fluttericon/font_awesome5_icons.dart';
import 'package:fluttericon/modern_pictograms_icons.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/textField.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';

class EditProfile extends StatelessWidget {
  EditProfile({super.key});

  DashboardController controller = Get.find();
  RxBool isPassword = true.obs;
  RxBool isConfirmPassword = true.obs;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.secondaryColor.withOpacity(0.8),

      appBar: AppBar(
        elevation: 5,
        toolbarHeight: Platform.isIOS?kToolbarHeight:kToolbarHeight+10,
        backgroundColor: DynamicColors.secondaryColor,
        leadingWidth:Platform.isIOS?null: 50,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10, ),
          child: AppBarLeading(),
        ),
        title: Text(
          "Edit Profile",
          style: skranjiRegular(color: DynamicColors.whiteColor),
        ),
        centerTitle: true,

        bottom: PreferredSize(
          preferredSize: Size.fromHeight(Utils.height(context) / 4),
          child: Column(
            children: [
              SizedBox(
                height: 30,
              ),
              Center(
                child: Container(
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: DynamicColors.buttonColor, width: 2)),
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(fit: BoxFit.cover,
                              image: CachedNetworkImageProvider(profileTwo))),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Christy Angel",
                style: skranjiRegular(),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "christyangle123@gmail.com",
                style: skranjiRegular(fontSize: 16),
              ),
              SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20,
              ),
              Text("Name",style: josefRegular(),),
              SizedBox(
                height: 5,
              ),
              CustomTextField(
                controller: controller.signUpNameController,
                mainPadding: EdgeInsets.zero,
                padding: EdgeInsets.only(top: 12),
                hint: "Name",
                textCapitalization: TextCapitalization.none,
                isUnderLineBorder: false,
                isEmail: true,
                prefixIcon: Icon(
                  ModernPictograms.mail, color: Colors.grey,),
                validationError: "Name",
              ),

              SizedBox(height: 20,),
              Text("Email",style: josefRegular(),),
              SizedBox(
                height: 5,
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
                  ModernPictograms.mail, color: Colors.grey,),
                validationError: "Email",
              ),

              SizedBox(height: 20,),
              Text("Change Nationality",style: josefRegular(),),
              SizedBox(
                height: 5,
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
                    favorite: <String>['FR'],
                    //Optional. Shows phone code before the country name.
                    showPhoneCode: true,
                    onSelect: (Country country) {
                      print('Select country: ${country.displayName}');
                      controller.countryController.text = country.name;
                    },
                    upperWidget: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10,),
                          AppBarLeading(),
                          SizedBox(height: 20,),
                          Text("Choose Location",style: josefRegular(color: Colors.black,fontSize: 22),),
                          SizedBox(height: 10,),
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
                            color: DynamicColors.textColorGrey
                        ),

                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: const Color(0xFF8C98A8).withOpacity(0.2),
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
                isEmail: true,
                readOnly: true,
                prefixIcon: Icon(
                  ModernPictograms.location, color: Colors.grey,),
                suffixIcon: InkWell(

                  child: Icon(
                    Icons.my_location,
                    size: 18,
                    color: Colors.grey,
                  ),
                ),
                validationError: "Password",
              ),
              SizedBox(height: 20,),
              Text("Password",style: josefRegular(),),
              SizedBox(
                height: 5,
              ),
              Obx(() {
                return CustomTextField(
                  controller: controller.signUpPasswordController,
                  mainPadding: EdgeInsets.zero,
                  padding: EdgeInsets.only(top: 12),
                  hint: "Password",
                  textCapitalization: TextCapitalization.none,
                  isUnderLineBorder: false,
                  isEmail: true,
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
              Text("Confirm Password",style: josefRegular(),),
              SizedBox(
                height: 5,
              ),
              Obx(() {
                return CustomTextField(
                  controller: controller.signUpConfirmPasswordController,
                  mainPadding: EdgeInsets.zero,
                  padding: EdgeInsets.only(top: 12),
                  hint: "Confirm Password",
                  textCapitalization: TextCapitalization.none,
                  isUnderLineBorder: false,
                  isEmail: true,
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
              SizedBox(
                height: 30,
              ),
              CustomButton(
                text: "Update",
                isLong: true,
                onTap: () {

                },
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                borderColor: Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                style: skranjiBold(
                    color: DynamicColors.buttonSecondaryColor,
                    fontSize: 15),
              ),
              SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}


