import 'package:dio/dio.dart' as form;

import 'package:bot_toast/bot_toast.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Routes/app_pages.dart';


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
  final signUpConfirmPasswordController = TextEditingController();

  final forgotEmailController = TextEditingController();
  final resetPasswordController = TextEditingController();
  final resetConfirmPasswordController = TextEditingController();


  var googleLoading = false.obs;





  ///API Calls

  signingUp() async {
    try{
      token = await FirebaseMessaging.instance.getToken();
    }catch(e){
      print(e);
    }
    var formData = form.FormData.fromMap({
      "name": signUpNameController.text,
      "email": signUpEmailController.text,
      "password": signUpPasswordController.text,
      "device_token": token??"",
    });
    String hitUrl = 'register';
    final response = await Api.singleton.post(formData, hitUrl, auth: true);
    if (response.statusCode == 200) {
      signUpEmailController.clear();
      signUpPasswordController.clear();

      BotToast.showText(text: "Register Successfully");
      Get.offAllNamed(Routes.loginScreen);
    }
  }

  login() async {
    form.FormData formData = form.FormData.fromMap({
      "email": signInEmailController.text,
      "password": signInPasswordController.text,
      'device_token': token,
    });
    form.Response response = await Api.singleton.post(
      formData,
      'login',
      auth: true,
      nonFormContent: true,
    );
    if (response.statusCode == 200) {
      Api.singleton.sp.write('token', response.data['token']);
      //print(Api.singleton.sp.read('token'));

      Api.singleton.sp.write('username', response.data['data']['username']);
      Api.singleton.sp.write('email', response.data['data']['email']);
      Api.singleton.sp.write('id', response.data['data']['id']);
      // Get.offAllNamed(Routes.dashboard);

    }
  }
}
