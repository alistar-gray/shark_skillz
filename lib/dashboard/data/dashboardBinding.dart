import 'package:get/get.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';

import '../../Components/audioPlayer.dart';

class DashboardBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<AudioPlayerService>(() => AudioPlayerService());
  }
}
