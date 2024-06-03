import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/dashboard/data/dashboardData.dart';
import 'package:sharkSkills/dashboard/model/mainOceanModel.dart';
import 'package:sharkSkills/dashboard/model/oceanStagesModel.dart';
import 'package:sharkSkills/dashboard/model/oceansModel.dart';
import 'package:sharkSkills/intro/data/introData.dart';

class DashboardController extends GetxController{

  DashboardData dashboardData = DashboardData();

  final signUpEmailController = TextEditingController();
  final signUpNameController = TextEditingController();
  final signUpPasswordController = TextEditingController();
  final countryController = TextEditingController();
  final signUpConfirmPasswordController = TextEditingController();

  MainOceanModel? oceansModel;
  OceanStagesModel? oceansStagesModel;




  @override
  void onInit() {

    getAllOceans();
    super.onInit();
  }


  getAllOceans({bool noUpdate = false})async{
    oceansModel = await dashboardData.getOceans();
    if(noUpdate == false){
      if (oceansModel!.data!.data!.every((e) => e.userSelectedOcean == false)) {
        selectOceanStage(oceansModel!.data!.data!.first.oceanId!);
        getAllOceans(noUpdate:true);
      } else {
        getOceansStages();
      }
    }
  }


  getOceansStages()async{
    oceansStagesModel = await dashboardData.getOceansStages();
    if(oceansStagesModel!.data!.every((e)=>e.isStageComplete == null)){
      oceansStagesModel!.data![0].isActive = true;
      if(oceansStagesModel!.data!.length > 1){
        oceansStagesModel!.data![1].isNextStage = true;
      }
    }else{
     int index = oceansStagesModel!.data!.lastIndexWhere((e)=>e.isActive == true);
     if(index != -1){
       if(oceansStagesModel!.data!.length > index +1){
         oceansStagesModel!.data![index +1].isNextStage = true;
       }
     }
    }
    update();
  }

  selectOceanStage(int oceanId) async {
    final response = await dashboardData.selectOceanStage(oceanId);
    if (response.statusCode == 200) {
      getAllOceans();

    }
  }
}