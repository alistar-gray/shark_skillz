import 'package:get/get.dart';
import 'package:sharkSkills/intro/data/introController.dart';

class IntroBinding implements Bindings {

  @override
  void dependencies() {
    Get.lazyPut<IntroController>(() => IntroController());
  }
}

