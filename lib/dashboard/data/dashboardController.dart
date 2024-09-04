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
import 'package:sharkSkills/dashboard/model/challengesModel.dart';
import 'package:sharkSkills/dashboard/model/completeChallengeModel.dart';
import 'package:sharkSkills/dashboard/model/completeQuizModel.dart';
import 'package:sharkSkills/dashboard/model/leaderboardModel.dart';
import 'package:sharkSkills/dashboard/model/oceanStagesModel.dart';
import 'package:sharkSkills/dashboard/model/oceansModel.dart';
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

  OceansModel? oceansModel;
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
    oceansModel = await dashboardData.getTopicOceans();
    oceansModel!.data!.sort((a, b) => a.updatedAt!.compareTo(b.updatedAt!));
    if (noUpdate == false) {
      if (oceansModel!.data!.every((e) => e.isSelected!.value == false)) {
        selectOceanStage(oceansModel!.data!.first.id!);
        getAllOceans(noUpdate: true);
      } else {
        selectOceanStage(
            oceansModel!.data!
                .singleWhere((e) => e.isSelected!.value == true)
                .id!,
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
    getChallenges(oceanId);
    getQuest(oceanId);
    getLeaderBoard(oceanId);
    final response = await dashboardData.selectOceanStage(oceanId);
    if (response.statusCode == 200) {
      getAllOceans(noUpdate: true);
      // if (noUpdate == false) {
      //   String name = response.data["data"]["ocean"]["name"];
      //   for (var e in oceansModel!.data!) {
      //     e.isSelected!.value = false;
      //   }
      //   int index = oceansModel!.data!
      //       .indexWhere((e) => e.name == name);
      //   if (index != -1) {
      //     oceansModel!.data![index].isSelected!.value = true;
      //   }else{
      //     oceansModel!.data![0].isSelected!.value = true;
      //   }
      //
      // }
      getOceansStages(oceanId);
    }
  }

  addQuestionAnswer(int oceanId, int answerId, int questionId, int lessonId,
      int stageId) async {
    await dashboardData.addQuestionAnswer(
        oceanId, answerId, questionId, lessonId, stageId);
  }

  ChallengesModel? challengesModel;
  ChallengesModel? questModel;

  getChallenges(oceanId) async {
    challengesModel = await dashboardData.getChallenges(oceanId);
    update();
  }
  getQuest(oceanId) async {
    questModel = await dashboardData.getQuest(oceanId);
    update();
  }

  LeaderboardModel? leaderboardModel;
  getLeaderBoard(oceanId) async {
    leaderboardModel = await dashboardData.getLeaderBoard(oceanId);
    update();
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


  Future<CompleteChallengeModel> completeQuest(
    int oceanId,
    int questId,
    int time,
    String type,
  ) async {
    if(type == "quest"){
      return await dashboardData.completeQuest(oceanId, questId,time);
    }else{
      return await dashboardData.completeChallenge(oceanId, questId,time);

    }
  }


  Future<form.Response> questAddQuestionAnswer(
    int oceanId,
    int lessonId,
    int stageId,
    String type,
    int questId,
  ) async {
    return await dashboardData.questAddQuestionAnswer(oceanId, lessonId, stageId,type,questId);
  }

  List<StagesModelData> stageData = [];
  getAllStages(int stageId, int oceanId) async {
    stageData.clear();
    stagesModel = await dashboardData.getAllStages(stageId, oceanId);
    final d = await dashboardData.getAllStages(stageId, oceanId);
    stageData = d.data!;
    stagesModel!.data!.removeWhere((e) => e.isLessonComplete != null);
    update();
  }

  coinsDetect(int stageId, int oceanId) async {
    await dashboardData.coinsDetect(oceanId, stageId);
    getUserDetails();
  }

  QuestionsModel? questionsModel;
  questQA(int oceanId,String level,String type) async {
    questionsModel = await dashboardData.questQA(oceanId, level,type);
    update();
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
