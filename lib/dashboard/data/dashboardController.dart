import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/Dummy.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Credentials/model/authModel.dart';
import 'package:sharkSkills/dashboard/data/dashboardData.dart';
import 'package:sharkSkills/dashboard/model/completeQuizModel.dart';
import 'package:sharkSkills/dashboard/model/mainOceanModel.dart';
import 'package:sharkSkills/dashboard/model/oceanCompletedModel.dart';
import 'package:sharkSkills/dashboard/model/oceanStagesModel.dart';
import 'package:sharkSkills/dashboard/model/stagesData.dart';
import 'package:sharkSkills/singletonUser.dart';
import 'package:dio/dio.dart' as form;
import 'package:http_parser/http_parser.dart';

class DashboardController extends GetxController {
  RxInt indexed = 0.obs;
  DashboardData dashboardData = DashboardData();
  PageController pageController = PageController();
  final signUpEmailController = TextEditingController();
  final signUpNameController = TextEditingController();
  final signUpPasswordController = TextEditingController();
  final countryController = TextEditingController();
  final signUpConfirmPasswordController = TextEditingController();

  final updateEmailController = TextEditingController();
  final updateNameController = TextEditingController();
  final updateCountryController = TextEditingController();

  MainOceanModel? oceansModel;
  OceanStagesModel? oceansStagesModel;
  StagesModel? stagesModel;
  CompleteQuizModel? oceanCompletedModel;
  UserDetails? userDetails;
  Rx<XFile?> file = XFile(dummyProfile).obs;
  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    getUserDetails();
    getAllOceans();
    super.onInit();
  }

  getAllOceans({bool noUpdate = false}) async {
    oceansModel = await dashboardData.getOceans();
    oceansModel!.data!.data!
        .sort((a, b) => a.updatedAt!.compareTo(b.updatedAt!));
    if (noUpdate == false) {
      if (oceansModel!.data!.data!.every((e) => e.userSelectedOcean == false)) {
        selectOceanStage(oceansModel!.data!.data!.first.oceanId!);
        getAllOceans(noUpdate: true);
      } else {
        selectOceanStage(oceansModel!.data!.data!.first.oceanId!,
            noUpdate: true);
      }
    }
  }

  getOceansStages(oceanId) async {
    oceansStagesModel = await dashboardData.getOceansStages(oceanId);
    if (oceansStagesModel!.data!.isNotEmpty) {
      if (oceansStagesModel!.data!.every((e) => e.isStageComplete == null)) {
        oceansStagesModel!.data![0].isActive = true;
        if (oceansStagesModel!.data!.length > 1) {
          oceansStagesModel!.data![1].isNextStage = true;
        }
      } else {
        int lastIndex = oceansStagesModel!.data!
            .lastIndexWhere((e) => e.isCompleted == true);
        if (lastIndex != -1) {
          if (oceansStagesModel!.data!.length > lastIndex + 1) {
            oceansStagesModel!.data![lastIndex + 1].isActive = true;
            if (oceansStagesModel!.data!.length > lastIndex + 2) {
              oceansStagesModel!.data![lastIndex + 2].isNextStage = true;
            }
          }
        }
        int index =
            oceansStagesModel!.data!.lastIndexWhere((e) => e.isActive == true);
        if (index != -1) {
          if (oceansStagesModel!.data!.length > index + 1) {
            oceansStagesModel!.data![index + 1].isNextStage = true;
          }
        }
      }
    }
    update();
  }

  selectOceanStage(int oceanId, {bool noUpdate = false}) async {
    final response = await dashboardData.selectOceanStage(oceanId);
    if (response.statusCode == 200) {
      if (noUpdate == false) {
        oceansModel!.data!.data!.removeWhere((e) => e.oceanId == oceanId);
        int index = oceansModel!.data!.data!
            .indexWhere((e) => e.userSelectedOcean == true);
        if (index != -1) {
          oceansModel!.data!.data![index].userSelectedOcean = false;
        }
        oceansModel!.data!.data!.insert(
            0, OceanModelResult.fromJson(response.data["data"], isTrue: true));
      }
      getOceansStages(oceanId);
    }
  }

  addQuestionAnswer(
      int oceanId, int answerId, int questionId, int lessonId, int stageId) async {

    await dashboardData.addQuestionAnswer(
        oceanId, answerId, questionId, lessonId,stageId);
  }

  isCompleteQuiz(int stageId, int oceanId, {int? time}) async {
    oceanCompletedModel =
        await dashboardData.isCompleteQuiz(stageId, oceanId, time: time);
    update();
    getUserDetails();
    selectOceanStage(oceanId);
  }

  Future<form.Response> completeLesson(
    int oceanId,
    int lessonId,
    int stageId,
  ) async {
    return await dashboardData.completeLesson(oceanId, lessonId, stageId);
  }
  List<StagesModelData> stageData = [];
  getAllStages(int stageId, int oceanId) async {
    stageData.clear();
     stagesModel = await dashboardData.getAllStages(stageId, oceanId);
    final d  = await dashboardData.getAllStages(stageId, oceanId);
    stageData = d.data!;
    stagesModel!.data!.removeWhere((e)=>e.isLessonComplete != null);
    update();
  }


  coinsDetect(int stageId, int oceanId) async {
   final response = await dashboardData.coinsDetect(oceanId, stageId);
    getUserDetails();
  }

  getUserDetails() async {
    final user = await dashboardData.getUserDetails();
    SingletonUser.singletonClass.setUser(user);
    userDetails = user;
    file.value = XFile(userDetails!.profilePicture!);
    update();
  }

  logout() async {
    await dashboardData.logout();
  }

  imgFromCamera(context, ImageSource source) async {
    try {
      XFile? image = await _picker.pickImage(
          source: source, imageQuality: 50, maxHeight: 1200, maxWidth: 1200);

      if (file.value != null) {
        CroppedFile? croppedFile = await ImageCropper.platform.cropImage(
          sourcePath: image!.path,
          aspectRatioPresets: [
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio3x2,
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.ratio16x9
          ],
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

  updateProfile() async {
    form.MultipartFile? multipartFile;
    if (file.value!.path != dummyProfile) {
      multipartFile = form.MultipartFile.fromFileSync(file.value!.path,
          filename: "Image.${file.value!.path.split(".").last}",
          contentType: MediaType("image", file.value!.path.split(".").last,
              {"fileName": file.value!.path}));
    }
    var formData = form.FormData.fromMap({
      "name": updateNameController.text,
      "country": updateCountryController.text,
      if (multipartFile != null) "image": multipartFile,
    });
    String hitUrl = 'update-profile/${Api.singleton.sp.read("id")}';
    final response =
        await Api.singleton.post(formData, hitUrl, multiPart: true);
    if (response.statusCode == 200) {
      getUserDetails();
      Get.back();
      BotToast.showText(text: "Updated Successfully");
    }
  }
}
