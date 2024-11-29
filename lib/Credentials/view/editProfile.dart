import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;
import 'package:fluttericon/modern_pictograms_icons.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'package:sharkSkills/Components/Buttons.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/Dummy.dart';
import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:sharkSkills/Components/appBarWidget.dart';
import 'package:sharkSkills/Components/textField.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';

class EditProfile extends StatefulWidget {
  EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  DashboardController controller = Get.find();

  RxBool isPassword = true.obs;

  RxBool isConfirmPassword = true.obs;

  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    controller.updateNameController.text = controller.userDetails!.name ?? "";
    controller.updateEmailController.text = controller.userDetails!.email ?? "";
    controller.updateCountryController.text =
        controller.userDetails!.country ?? "";
    controller.file.value =
        XFile(controller.userDetails!.profilePicture ?? dummyProfile);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.secondaryColor.withOpacity(0.8),
      appBar: AppBar(
        elevation: 5,
        toolbarHeight: Platform.isIOS ? kToolbarHeight : kToolbarHeight + 10,
        backgroundColor: DynamicColors.secondaryColor,
        leadingWidth: Platform.isIOS ? null : 50,
        leading: Padding(
          padding: const EdgeInsets.only(
            left: 10,
          ),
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
              GestureDetector(
                onTap: () {
                  bottomSheet(context);
                },
                child: Stack(
                  alignment: Alignment(1, 1),
                  children: [
                    Center(
                      child: Container(
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: DynamicColors.buttonColor, width: 2)),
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
                                          : FileImage(File(
                                                  controller.file.value!.path))
                                              as ImageProvider)),
                            );
                          }),
                        ),
                      ),
                    ),
                    Align(
                        alignment: Alignment(0.18, 1),
                        child: svg.SvgPicture.asset("assets/editIcon.svg"))
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                controller.userDetails!.name ?? "",
                style: skranjiRegular(),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                controller.userDetails!.email ?? "",
                style: skranjiRegular(fontSize: 16),
              ),
              SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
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
                  "Name",
                  style: josefRegular(),
                ),
                SizedBox(
                  height: 5,
                ),
                CustomTextField(
                  controller: controller.updateNameController,
                  mainPadding: EdgeInsets.zero,
                  padding: EdgeInsets.only(top: 12),
                  hint: "Name",
                  textCapitalization: TextCapitalization.none,
                  isUnderLineBorder: false,
                  prefixIcon: Icon(
                    ModernPictograms.mail,
                    color: Colors.grey,
                  ),
                  validationError: "Name",
                ),

                SizedBox(
                  height: 20,
                ),
                Text(
                  "Change Nationality",
                  style: josefRegular(),
                ),
                SizedBox(
                  height: 5,
                ),
                CustomTextField(
                  controller: controller.updateCountryController,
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
                        controller.updateCountryController.text = country.name;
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
                          hintStyle:
                              josefRegular(color: DynamicColors.textColorGrey),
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
                  validationError: "Country",
                ),
                // SizedBox(height: 20,),
                // Text("Password",style: josefRegular(),),
                // SizedBox(
                //   height: 5,
                // ),
                // Obx(() {
                //   return CustomTextField(
                //     controller: controller.signUpPasswordController,
                //     mainPadding: EdgeInsets.zero,
                //     padding: EdgeInsets.only(top: 12),
                //     hint: "Password",
                //     textCapitalization: TextCapitalization.none,
                //     isUnderLineBorder: false,
                //     isEmail: true,
                //     prefixIcon: Icon(
                //       ModernPictograms.lock, color: Colors.grey,),
                //     suffixIcon: InkWell(
                //       onTap: () {
                //         isPassword.value = !isPassword.value;
                //       },
                //       child: Icon(
                //         isPassword.value == true
                //             ? FontAwesome5.eye_slash
                //             : FontAwesome5.eye,
                //         size: 18,
                //         color: Colors.grey,
                //       ),
                //     ),
                //     validationError: "Password",
                //   );
                // }),
                //
                // SizedBox(height: 20,),
                // Text("Confirm Password",style: josefRegular(),),
                // SizedBox(
                //   height: 5,
                // ),
                // Obx(() {
                //   return CustomTextField(
                //     controller: controller.signUpConfirmPasswordController,
                //     mainPadding: EdgeInsets.zero,
                //     padding: EdgeInsets.only(top: 12),
                //     hint: "Confirm Password",
                //     textCapitalization: TextCapitalization.none,
                //     isUnderLineBorder: false,
                //     isEmail: true,
                //     suffixIcon: InkWell(
                //       onTap: () {
                //         isConfirmPassword.value = !isConfirmPassword.value;
                //       },
                //       child: Icon(
                //         isConfirmPassword.value == true
                //             ? FontAwesome5.eye_slash
                //             : FontAwesome5.eye,
                //         size: 18,
                //         color: Colors.grey,
                //       ),
                //     ),
                //     prefixIcon: Icon(
                //       ModernPictograms.lock, color: Colors.grey,),
                //     validationError: "Confirm Password",
                //   );
                // }),
                SizedBox(
                  height: 30,
                ),
                CustomButton(
                  text: "Update",
                  isLong: true,
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      controller.updateProfile();
                    }
                  },
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                  borderColor: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  style: skranjiBold(
                      color: DynamicColors.buttonSecondaryColor, fontSize: 15),
                ),
                SizedBox(
                  height: 20,
                ),
                CustomButton(
                  text: "Delete Account",
                  isLong: true,
                  onTap: () {
                    Alert(
                      onWillPopActive: false,
                      context: context,
                      title: "Are you sure you want to delete this account ?",
                      closeIcon: SizedBox.shrink(),
                      content: Column(
                        children: [
                          SizedBox(
                            height: 20,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: Center(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomContainer(
                                    color: DynamicColors.accentColor,
                                    buttonSecondaryColor:
                                        DynamicColors.accentColor,
                                    buttonPrimaryColor:
                                        DynamicColors.accentColor,
                                    onTap: () {
                                      Get.back();
                                    },
                                    padding: EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 20),
                                    borderColor: Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    child: Text(
                                      "Cancel",
                                      style: skranjiBold(
                                          color: DynamicColors.black,
                                          fontSize: 15),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  CustomButton(
                                    text: "Delete",
                                    isLong: true,
                                    onTap: () {
                                      controller.deleteAccount();
                                    },
                                    padding: EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 20),
                                    borderColor: Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    style: skranjiBold(
                                        color:
                                            DynamicColors.buttonSecondaryColor,
                                        fontSize: 15),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      style: AlertStyle(
                          titleStyle: josefRegular(
                              color: Colors.black, fontWeight: FontWeight.w200),
                          backgroundColor: DynamicColors.whiteColor,
                          animationDuration: Duration(milliseconds: 400),
                          animationType: AnimationType.fromTop,
                          alertAlignment: Alignment.center,
                          isButtonVisible: false,
                          isOverlayTapDismiss: true),
                    ).show();
                  },
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                  borderColor: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  style: skranjiBold(
                      color: DynamicColors.buttonSecondaryColor, fontSize: 15),
                ),
                SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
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
}
