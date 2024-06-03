import 'package:dio/dio.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/dashboard/model/mainOceanModel.dart';
import 'package:sharkSkills/dashboard/model/oceanStagesModel.dart';
import 'package:sharkSkills/dashboard/model/oceansModel.dart';

class DashboardData{
  Future<OceansModel> getTopicOceans() async {

    final response = await Api.singleton.get(
      'show-user-oceans',
    );
    if (response.statusCode == 200) {
      return OceansModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }


  Future<MainOceanModel> getOceans() async {

    final response = await Api.singleton.get(
      'show-user-oceans',
    );
    if (response.statusCode == 200) {
      return MainOceanModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<OceanStagesModel> getOceansStages() async {

    final response = await Api.singleton.get(
      'stages?ocean_id=${Api.singleton.sp.read("oceanId")}',
    );
    if (response.statusCode == 200) {
      return OceanStagesModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<Response> selectOceanStage(int oceanId) async {

    final response = await Api.singleton.post({
      "ocean_id":oceanId
    },
      'user-selected-option',
    );
    if (response.statusCode == 200) {
      Api.singleton.sp.write("oceanId", response.data["data"]["id"]);
      return response;
    } else {
      throw Exception(response.statusMessage);
    }
  }

}