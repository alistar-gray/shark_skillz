import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Components/socketClass.dart';
import 'package:sharkSkills/Components/utils.dart';
import 'package:sharkSkills/Credentials/controller/credentialController.dart';
import 'package:sharkSkills/Credentials/model/authModel.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/singletonUser.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () async {
      if (Api.singleton.sp.read("token") == null) {
        if (Api.singleton.sp.read("isIntro") == false) {
          Get.toNamed(Routes.introScreen);
        } else {
          Get.offAllNamed(Routes.selectionScreen);
        }
      } else {
        final response = await Api.singleton.interceptorGet(
            "other-user-profile/${Api.singleton.sp.read("id")}");
        if (response.statusCode == 200) {
          UserDetails details = UserDetails.fromJson(response.data['data']);
          SingletonUser.singletonClass.setUser(details);
          if (details.emailVerifiedAt == null) {
            CredentialController controller = Get.put(CredentialController());
            controller.resendOtp("email_otp",
                email: details.email,
                toDashboard: details.isTopic == 0 ? false : true);
          } else if (details.isTopic == 0) {
            Get.offAllNamed(Routes.welcome);
          } else {
            // SocketClass.singleton.connectSocket();
            Get.offAllNamed(Routes.dashboard);
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Utils.height(context),
      width: Utils.width(context),
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover, image: Svg("assets/background.svg"))),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Image.asset(
            "assets/gifs/splash.gif",
            height: Utils.height(context) / 2,
          ),
        ),
      ),
    );
  }
}
