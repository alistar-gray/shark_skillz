import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart' as form;

import 'package:bot_toast/bot_toast.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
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
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../Components/loader.dart';

String? token = "";

class CredentialController extends GetxController {
  final resetEmailController = TextEditingController();
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  final FirebaseAuth _auth = FirebaseAuth.instance;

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
  signingUp(
      {
      // bool googleSignIn = false,
      // bool facebookSignIn = false,
      // bool appleSignIn = false,
      bool isSocialSignIn = false,
      String? socialType,
      bool socialAuthFromlogin = false,
      SocialAuthUserModel? userData}) async {
    Api.singleton.sp.write('id', null);
    dynamic formData;
    final deviceId = await MobileDeviceIdentifier().getDeviceId();
    try {
      token =
          await FirebaseMessaging.instance.getToken() ?? "tok-1234567890jhcudb";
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
    // if (googleSignIn || facebookSignIn)
    print("is social :: $isSocialSignIn");
    if (isSocialSignIn) {
      formData = form.FormData.fromMap({
        "name": userData!.name!,
        "email": userData.email,
        "device_id": deviceId,
        "platform": Platform.isIOS ? "ios" : "android",
        // "device_token": token ?? "tok-386r489yhf84ysjkdbskb",
        "device_token": "tok-386r489yhf84ysjkdbskb",
        "country": userData.country,
        "flag": userData.countryFlag,
        "signup_platform": socialType, //ye change krna hay
        // googleSignIn ? "google" : "facebook",
        "platform_id": userData.id,
        "is_agreed": 1,
        "image": userData.profileUrl,
      });
    } else {
      formData = form.FormData.fromMap({
        "name": signUpNameController.text,
        "email": signUpEmailController.text,
        "password": signUpPasswordController.text,
        "password_confirmation": signUpConfirmPasswordController.text,
        "device_id": deviceId,
        "platform": Platform.isIOS ? "ios" : "android",
        "device_token": token ?? "tok-386r489yhf84ysjkdbskb",
        "country": countryController.text,
        "flag": flagController.text.toUpperCase(),
        if (Api.singleton.sp.read("id") != null)
          "user_id": Api.singleton.sp.read("id"),
        "is_agreed": checkBox.value == true ? 1 : 0,
        if (multipartFile != null) "image": multipartFile,
      });
    }

    // print("sign up body :: ${formData.fields()}");
    String hitUrl =
        Api.singleton.sp.read("id") != null ? 'guest-sign-up' : 'register';
    final response = await Api.singleton.post(formData, hitUrl,
        auth: Api.singleton.sp.read("id") != null ? false : true,
        multiPart: true,
        firstTime: true);

    print("signup response :: ${response}");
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
      if (!socialAuthFromlogin) {
        BotToast.showText(text: "Register Successfully");
      }
      // if (googleSignIn || facebookSignIn)
      if (isSocialSignIn) {
        print("socialAuthFromlogin : ${socialAuthFromlogin}");
        print("isExistingUuser : ${model.data!.userDetails!.isExistingUuser}");

        if (socialAuthFromlogin) {
          print("in if");

          // check for login
          if (model.data!.userDetails!.isTopic == 0) {
            Get.offAllNamed(Routes.welcome);
          } else {
            Get.offAllNamed(Routes.dashboard);
          }
        } else {
          print("in else");

          // Get.offAllNamed(Routes.welcome);
          if (model.data!.userDetails!.isExistingUuser == 0) {
            Api.singleton.sp.write("fromSignup", true);
            Get.offAllNamed(Routes.welcome);
          } else {
            Api.singleton.sp.write("fromSignup", false);
            Get.offAllNamed(Routes.dashboard);
          }
        }
      } else {
        Get.offAllNamed(Routes.otpScreen, arguments: {
          "toDashboard": model.data!.userDetails!.isTopic == 0 ? false : true
        });
      }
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

  Future<User?> signInWithApple({bool fromLogin = false}) async {
    try {
      // Perform Apple Sign-In request
      final AuthorizationCredentialAppleID appleCredential =
          await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      // Create OAuth credential for Firebase
      final OAuthCredential credential = OAuthProvider("apple.com").credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );

      // Sign in with Firebase
      final UserCredential userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);

      // print("apple user name :: ${userCredential.user?.displayName}");
      // print("apple user email :: ${userCredential.user?.email}");
      // print(
      //     "apple user firebase token :: ${userCredential.credential?.accessToken}");

      if (userCredential != null) {
        List<String>? countryData = await getCurrentPosition();
        BotToast.closeAllLoading();
        SocialAuthUserModel userData = SocialAuthUserModel(
            name: userCredential.user?.displayName ?? "apple user",
            email: userCredential.user?.email ?? "abc@xyz.com",
            id: userCredential.user?.uid,
            profileUrl: userCredential.user?.photoURL,
            country: countryData![0],
            countryFlag: countryData[1].toUpperCase());
        await signingUp(
            // googleSignIn: true,
            isSocialSignIn: true,
            socialType: "apple",
            userData: userData,
            socialAuthFromlogin: fromLogin);
      }

      return userCredential.user;
    } catch (e) {
      BotToast.showText(text: "Error in Apple Sign-In: $e");

      return null;
    }
  }

  // Future<void> signInWithApple() async {
  //   try {
  //     // Perform Apple Sign-In request
  //     final AuthorizationCredentialAppleID appleCredential =
  //         await SignInWithApple.getAppleIDCredential(
  //       scopes: [
  //         AppleIDAuthorizationScopes.email,
  //         AppleIDAuthorizationScopes.fullName,
  //       ],
  //     );

  //     // Extract the user's data
  //     final String? identityToken = appleCredential.identityToken;
  //     final String? authorizationCode = appleCredential.authorizationCode;
  //     final String? email = appleCredential.email;
  //     final String? fullName = appleCredential.givenName;

  //     // Here, you would send the `identityToken` and `authorizationCode` to your backend for verification.
  //     print("Identity Token: $identityToken");
  //     print("Authorization Code: $authorizationCode");
  //     print("Email: $email");
  //     print("Full Name: $fullName");
  //   } catch (e) {
  //     print("sign in with apple :: ${e.toString()}");
  //   }
  // }

  Future<User?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) return null; // User canceled

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
          await _auth.signInWithCredential(credential);

      return userCredential.user;
    } catch (e) {
      BotToast.showText(text: "Error in Google Sign-In: $e");

      return null;
    }
  }

  Future<void> googleSignOut() async {
    await _googleSignIn.signOut();
    _googleSignIn.disconnect();
    await _auth.signOut();
  }

  Future<User?> signInWithFacebook() async {
    try {
      // Log in with Facebook
      final LoginResult result = await FacebookAuth.instance.login(
        permissions: [
          'email',
          'public_profile',
        ],
        loginBehavior: LoginBehavior.nativeWithFallback,
      );

      if (result.status == LoginStatus.success) {
        // Get the access token
        final AccessToken? accessToken = result.accessToken;

        if (accessToken != null) {
          // Create a Facebook credential for Firebase
          final credential =
              FacebookAuthProvider.credential(accessToken.tokenString);

          // Sign in with Firebase using the credential
          final UserCredential userCredential =
              await _auth.signInWithCredential(credential);

          print("facebook email :: ${userCredential.user?.email}");

          // Get the signed-in user
          final User? user = userCredential.user;

          return user;
        }
      } else {
        BotToast.showText(text: 'Facebook login failed: ${result.message}');

        return null;
      }
    } catch (e) {
      BotToast.showText(text: 'Error during Facebook Sign-In: $e');
      return null;
    }
    return null;
  }

  Future<void> facebookLogout() async {
    await FacebookAuth.instance.logOut();
    print("facebook Logged out");
  }

  Future<void> googleLogout() async {
    await _googleSignIn.signOut();
    print("google Logged out");
  }

  Future<void> social_sign_out() async {
    print(
        "logged out user email :: ${FirebaseAuth.instance.currentUser?.email}");

    if (SingletonUser.singletonClass.user?.signupPlatform == "google") {
      googleLogout();
    } else if (SingletonUser.singletonClass.user?.signupPlatform ==
        "facebook") {
      facebookLogout();
    } else {}

    await FirebaseAuth.instance.signOut();
  }

  googleSignInOntap({bool fromLogin = false}) async {
    showLoading();

    final user = await signInWithGoogle();
    if (user != null) {
      print("google user email :: ${user.email}");
      print("google user name :: ${user.displayName}");
      print("google user token :: ${user.getIdToken()}");

      List<String>? countryData = await getCurrentPosition();
      BotToast.closeAllLoading();
      SocialAuthUserModel userData = SocialAuthUserModel(
          name: user.displayName!,
          email: user.email!,
          id: user.uid,
          profileUrl: user.photoURL!,
          country: countryData![0],
          countryFlag: countryData[1].toUpperCase());
      await signingUp(
          // googleSignIn: true,
          isSocialSignIn: true,
          socialType: "google",
          userData: userData,
          socialAuthFromlogin: fromLogin);
    } else {
      BotToast.showText(text: "Sign-In failed");
      BotToast.closeAllLoading();
    }
  }

  facebookSignInOnTap({bool fromLogin = false}) async {
    try {
      final user = await signInWithFacebook();

      log("facebook sign in :: ${user?.email}");
      log("facebook sign in :: ${user?.displayName}");

      if (user != null) {
        List<String>? countryData = await getCurrentPosition();

        SocialAuthUserModel userData = SocialAuthUserModel(
            name: user.displayName!,
            email: user.email!,
            id: user.uid,
            profileUrl: user.photoURL!,
            country: countryData![0],
            countryFlag: countryData[1].toUpperCase());
        await signingUp(
            // facebookSignIn: true,
            isSocialSignIn: true,
            socialType: "facebook",
            userData: userData,
            socialAuthFromlogin: fromLogin);
      } else {
        BotToast.showText(text: "Sign-In failed");
      }
    } catch (err) {
      print(err);
    }
  }

  Future<bool> _handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      BotToast.showText(
        text: 'Location services are disabled. Please enable the services',
      );

      return false;
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        BotToast.showText(
          text: 'Location permissions are denied',
        );

        return false;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      BotToast.showText(
        text:
            'Location permissions are permanently denied, we cannot request permissions.',
      );

      return false;
    }
    return true;
  }

  Future<List<String>?> getCurrentPosition() async {
    final hasPermission = await _handleLocationPermission();

    if (!hasPermission) return null;

    try {
      Position position = await Geolocator.getCurrentPosition(
          // ignore: deprecated_member_use
          desiredAccuracy: LocationAccuracy.high);
      return await _getAddressFromLatLng(position);
    } catch (e) {
      debugPrint("Error getting position: $e");
      return null;
    }
  }

  Future<List<String>?> _getAddressFromLatLng(Position position) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];

        return [place.country!, place.isoCountryCode!];
      }
      return null;
    } catch (e) {
      debugPrint("Error getting address: $e");
      return null;
    }
  }
}

class SocialAuthUserModel {
  String? name;
  String? email;
  String? profileUrl;
  String? id;
  String? country;
  String? countryFlag;
  SocialAuthUserModel(
      {this.name,
      this.email,
      this.profileUrl,
      this.id,
      this.country,
      this.countryFlag});
}
