import 'dart:io';

import 'package:dio/dio.dart' as form;

import 'package:bot_toast/bot_toast.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http_parser/http_parser.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_device_identifier/mobile_device_identifier.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/Dummy.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Credentials/model/authModel.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/singletonUser.dart';

String? token = "";

class CredentialController extends GetxController {
  final resetEmailController = TextEditingController();

  ///SIGN IN
  final signInEmailController = TextEditingController();
  final signInPasswordController = TextEditingController();

  ///Profile
  final nameController = TextEditingController();
  final dobController = TextEditingController().obs;

  RxBool isPassword = true.obs;
  RxBool isConfirmPassword = true.obs;
  RxBool isResetPassword = true.obs;
  RxBool isResetConfirmPassword = true.obs;

  ///SIGN UP
  final signUpEmailController = TextEditingController();
  final signUpNameController = TextEditingController();
  final signUpPasswordController = TextEditingController();
  final countryController = TextEditingController();
  final flagController = TextEditingController();
  final signUpConfirmPasswordController = TextEditingController();

  final forgotEmailController = TextEditingController();
  final resetPasswordController = TextEditingController();
  final resetConfirmPasswordController = TextEditingController();
  Rx<XFile?> file = XFile(dummyProfile).obs;
  final ImagePicker _picker = ImagePicker();

  var googleLoading = false.obs;
  RxBool checkBox = false.obs;

  OtpFieldController controller = OtpFieldController();

  ///API Calls

  signingUp() async {
    final deviceId = await MobileDeviceIdentifier().getDeviceId();
    try {
      token = await FirebaseMessaging.instance.getToken();
    } catch (e) {
      print(e);
    }
    form.MultipartFile? multipartFile;
    if (file.value!.path != dummyProfile) {
      multipartFile = form.MultipartFile.fromFileSync(file.value!.path,
          filename: "Image.${file.value!.path.split(".").last}",
          contentType: MediaType("image", file.value!.path.split(".").last,
              {"fileName": file.value!.path}));
    }
    final formData = form.FormData.fromMap({
      "name": signUpNameController.text,
      "email": signUpEmailController.text,
      "password": signUpPasswordController.text,
      "password_confirmation": signUpConfirmPasswordController.text,
      "device_id": deviceId,
      "platform": Platform.isIOS ? "ios" : "android",
      "device_token": token ?? "",
      "country": countryController.text,
      "flag": flagController.text.toUpperCase(),
      if (Api.singleton.sp.read("id") != null)
        "user_id": Api.singleton.sp.read("id"),
      "is_agreed": checkBox.value == true ? 1 : 0,
      if (multipartFile != null) "image": multipartFile,
    });
    String hitUrl =
        Api.singleton.sp.read("id") != null ? 'guest-sign-up' : 'register';
    final response = await Api.singleton.post(formData, hitUrl,
        auth: Api.singleton.sp.read("id") != null ? false : true,
        multiPart: true,
        firstTime: true);
    if (response.statusCode == 200) {
      AuthModel model = AuthModel.fromJson(response.data);
      SingletonUser.singletonClass.setUser(model.data!.userDetails!);
      Api.singleton.sp.write('token', response.data['data']['token']);
      Api.singleton.sp
          .write('name', response.data['data']['user_details']['name']);
      Api.singleton.sp
          .write('email', response.data['data']['user_details']['email']);
      Api.singleton.sp.write('id', response.data['data']['user_details']['id']);
      Api.singleton.sp.write("guest", false);
      signUpEmailController.clear();
      signUpConfirmPasswordController.clear();
      signUpNameController.clear();
      signUpPasswordController.clear();
      file.value = XFile(dummyProfile);
      BotToast.showText(text: "Register Successfully");
      Get.offAllNamed(Routes.otpScreen, arguments: {
        "toDashboard": model.data!.userDetails!.isTopic == 0 ? false : true
      });
    }
  }

  guestSignUp() async {
    final deviceId = await MobileDeviceIdentifier().getDeviceId();
    try {
      token = await FirebaseMessaging.instance.getToken();
    } catch (e) {
      print(e);
    }

    final formData = form.FormData.fromMap({
      "device_id": deviceId,
      "platform": Platform.isIOS ? "ios" : "android",
      "device_token": token ?? "",
    });
    String hitUrl = 'guest-user-register';
    final response = await Api.singleton
        .post(formData, hitUrl, auth: true, multiPart: true, firstTime: true);
    if (response.statusCode == 200) {
      AuthModel model = AuthModel.fromJson(response.data);
      SingletonUser.singletonClass.setUser(model.data!.userDetails!);
      Api.singleton.sp.write('token', response.data['data']['token']);
      Api.singleton.sp
          .write('name', response.data['data']['user_details']['name']);
      Api.singleton.sp
          .write('email', response.data['data']['user_details']['email']);
      Api.singleton.sp.write('id', response.data['data']['user_details']['id']);

      Get.offAllNamed(Routes.welcome);
    }
  }

  login() async {
    final deviceId = await MobileDeviceIdentifier().getDeviceId();
    try {
      token = await FirebaseMessaging.instance.getToken();
    } catch (e) {
      print(e);
    }
    form.FormData formData = form.FormData.fromMap({
      "email": signInEmailController.text,
      "password": signInPasswordController.text,
      'device_token': token,
      "device_id": deviceId,
      "platform": Platform.isIOS ? "ios" : "android",
    });
    form.Response response = await Api.singleton.post(formData, 'login',
        auth: true, nonFormContent: true, firstTime: true);
    if (response.statusCode == 200) {
      AuthModel model = AuthModel.fromJson(response.data);
      SingletonUser.singletonClass.setUser(model.data!.userDetails!);
      Api.singleton.sp.write('token', response.data['data']['token']);
      Api.singleton.sp
          .write('name', response.data['data']['user_details']['name']);
      Api.singleton.sp
          .write('email', response.data['data']['user_details']['email']);
      Api.singleton.sp.write('id', response.data['data']['user_details']['id']);
      Api.singleton.sp.write("guest", false);
      Api.singleton.sp.write("fromSignup", false);
      if (model.data!.userDetails!.emailVerifiedAt == null) {
        resendOtp("email_otp");
        Get.offAllNamed(Routes.otpScreen, arguments: {
          "toDashboard": model.data!.userDetails!.isTopic == 0 ? false : true
        });
      } else if (model.data!.userDetails!.isTopic == 0) {
        Get.offAllNamed(Routes.welcome);
      } else {
        Get.offAllNamed(Routes.dashboard);
      }
    }
  }

  verifyOTP(otp, {bool fromVerify = false, toDashboard = false}) async {
    form.FormData formData = form.FormData.fromMap({
      "email": resetPasswordController.value.text.isNotEmpty
          ? forgotEmailController.text
          : Api.singleton.sp.read("email"),
      "otp": otp,
      if (resetPasswordController.value.text.isNotEmpty)
        "password": resetPasswordController.value.text,
      if (resetConfirmPasswordController.value.text.isNotEmpty)
        "password_confirmation": resetConfirmPasswordController.value.text,
    });
    form.Response response = await Api.singleton.post(
      formData,
      'verify-otp',
      nonFormContent: true,
    );
    if (response.statusCode == 200) {
      if (fromVerify == false) {
        BotToast.showText(text: "Password has been reset");
        Get.offAllNamed(Routes.loginScreen);
      } else {
        if (toDashboard == false) {
          Api.singleton.sp.write("fromSignup", true);
          Get.offAllNamed(Routes.welcome);
        } else {
          Api.singleton.sp.write("guest", false);
          Get.offAllNamed(Routes.dashboard);
        }
      }
    }
  }

  resendOtp(type,
      {email, token, fromReset = false, toDashboard = false}) async {
    form.FormData formData = form.FormData.fromMap({
      "email": email ?? Api.singleton.sp.read("email"),
      "type": type,
    });
    form.Response response = await Api.singleton
        .post(formData, 'send-password-otp', nonFormContent: true, auth: true);
    if (response.statusCode == 200) {
      BotToast.showText(text: "OTP has been sent to your email");

      if (fromReset == true) {
        Get.toNamed(Routes.resetPassword);
      } else {
        Get.offAllNamed(Routes.otpScreen,
            arguments: {"toDashboard": toDashboard});
      }
    }
  }

  resetPassword(otp) async {
    form.FormData formData = form.FormData.fromMap({
      "email": forgotEmailController.text,
      "password": resetPasswordController.text,
      "otp": otp,
      "password_confirmation": resetConfirmPasswordController.text,
    });
    form.Response response = await Api.singleton
        .post(formData, 'reset-password', nonFormContent: true, auth: true);
    if (response.statusCode == 200) {
      BotToast.showText(text: "Reset Password Successfully");
      Get.offAllNamed(Routes.loginScreen);
    }
  }

  imgFromCamera(context, ImageSource source) async {
    try {
      XFile? image = await _picker.pickImage(
          source: source, imageQuality: 50, maxHeight: 1200, maxWidth: 1200);

      if (file.value != null) {
        CroppedFile? croppedFile = await ImageCropper.platform.cropImage(
          sourcePath: image!.path,
          uiSettings: [
            AndroidUiSettings(
                toolbarTitle: 'Cropper',
                toolbarColor: DynamicColors.primaryColor,
                toolbarWidgetColor: Colors.white,
                initAspectRatio: CropAspectRatioPreset.original,
                lockAspectRatio: false),
            IOSUiSettings(
              title: 'Cropper',
            )
          ],
        );
        if (croppedFile == null) {
          file.value = image;
        } else {
          file.value = XFile(croppedFile.path);
        }
      }
    } catch (e) {
      BotToast.showText(text: e.toString());
    }
  }
}
