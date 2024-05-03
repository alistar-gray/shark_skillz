import 'package:get/get.dart';
import 'package:sharkSkills/dashboard/data/dashboardController.dart';

class DashboardBinding implements Bindings {

  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
  }
}

