import 'package:get/get.dart';
import 'package:dio/dio.dart' as form;
import 'package:sharkSkills/dashboard/data/dashboardData.dart';
import 'package:sharkSkills/dashboard/model/oceansModel.dart';
import 'package:sharkSkills/intro/data/introData.dart';
import 'package:sharkSkills/intro/model/topicsModel.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Routes/app_pages.dart';

class IntroController extends GetxController {
  IntroData introData = IntroData();
  DashboardData dashboardData = DashboardData();
  TopicsModel? topicsModel;
  OceansModel? oceansModel;
  bool topicWait = false;

  @override
  void onInit() {
    getOceans();
    getAllTopics();
    super.onInit();
  }

  getAllTopics() async {
    topicsModel = await introData.getTopics();

    update();
  }

  getOceans() async {
    oceansModel = await dashboardData.getTopicOceans();
    update();
  }

  addTopics() async {
    form.FormData data = form.FormData();
    for (int i = 0; i < topicsModel!.data!.length; i++) {
      data.fields.add(
          MapEntry('question_id[$i]', topicsModel!.data![i].id.toString()));
      for (int j = 0; j < topicsModel!.data![i].answers!.length; j++) {
        data.fields.add(MapEntry(
            'answer[$i][$j]', topicsModel!.data![i].answers![j].id.toString()));
      }
    }
    form.Response response = await Api.singleton.post(
      data,
      'add-topic',
      nonFormContent: true,
    );
    if (response.statusCode == 200) {
      Get.offAllNamed(Routes.dashboard);
    }
  }

  addOceans() async {
    form.FormData data = form.FormData();
    List<int> id = [];
    for (int i = 0; i < oceansModel!.data!.length; i++) {
      if (oceansModel!.data![i].isSelected!.value == true) {
        id.add(oceansModel!.data![i].id!);
        data.fields
            .add(MapEntry('ocean_id[]', oceansModel!.data![i].id.toString()));
      }
    }
    form.Response response = await Api.singleton.post(
      {"ocean_id[]": id},
      'add-user-ocean',
      nonFormContent: true,
    );
    if (response.statusCode == 200) {
      getOceanId();
    }
  }

  Future<form.Response> getOceanId() async {
    final ocean = await Api.singleton.get("single-ocean");
    if (ocean.statusCode == 200) {
      Api.singleton.sp.write("oceanId", ocean.data["data"]["id"]);
      await DashboardData().selectOceanStage(ocean.data["data"]["id"]);
      return ocean;
    } else {
      throw Exception(ocean.statusMessage);
    }
  }
}
