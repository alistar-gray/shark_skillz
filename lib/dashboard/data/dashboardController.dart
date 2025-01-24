import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/CustomAlert.dart';
import 'package:sharkSkills/Components/Dummy.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Credentials/model/authModel.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/data/dashboardData.dart';
import 'package:sharkSkills/dashboard/model/badgesModel.dart';
import 'package:sharkSkills/dashboard/model/challengesModel.dart';
import 'package:sharkSkills/dashboard/model/coinsModel.dart';
import 'package:sharkSkills/dashboard/model/completeChallengeModel.dart';
import 'package:sharkSkills/dashboard/model/completeQuizModel.dart';
import 'package:sharkSkills/dashboard/model/leaderboardModel.dart';
import 'package:sharkSkills/dashboard/model/oceanStagesModel.dart';
import 'package:sharkSkills/dashboard/model/oceansModel.dart';
import 'package:sharkSkills/dashboard/model/packagesModel.dart';
import 'package:sharkSkills/dashboard/model/singleBadgeModel.dart';
import 'package:sharkSkills/dashboard/model/stagesData.dart';
import 'package:sharkSkills/dashboard/model/transactionHistoryModel.dart';
import 'package:sharkSkills/singletonUser.dart';
import 'package:dio/dio.dart' as form;
import 'package:http_parser/http_parser.dart';
// ignore: depend_on_referenced_packages
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import '../model/miniQuestModel.dart';

class DashboardController extends GetxController with WidgetsBindingObserver {
  RxInt currentPage = 1.obs;
  RxBool isLoading = false.obs;
  RxBool hasMoreItems = true.obs;
  int totalQuestions = 0;
  int remainingQuestions = 0;
  RxInt dashboardIndex = 0.obs;
  AudioPlayer? audioPlayer;
  AppLifecycleState? oceanState;

  RxInt indexed = 0.obs;

  DashboardData dashboardData = DashboardData();
  PageController pageController = PageController();
  final ScrollController scrollController = ScrollController();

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
  MiniQuizModel? miniQuizModel;
  List<ProductDetails> products = [];
  CompleteQuizModel? oceanCompletedModel;
  UserDetails? userDetails;
  Rx<XFile?> file = XFile(dummyProfile).obs;

  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    getAllOceans();
    getCoinsData();
    getPackagesList();
    initStoreInfo();
    getUserDetails();
    getTransactionHistoryWithPagination();
    getBadges();
    // pagingController.addPageRequestListener((pageKey) {
    //   fetchPage(pageKey);
    // });

    // getTransactionHistory(1);
    dashboardData.dailyLogin();
    super.onInit();
  }

  void initializeQuestions(int questions) {
    totalQuestions = questions;
    remainingQuestions = totalQuestions;
  }

  void nextQuestion() {
    if (remainingQuestions > 0) {
      remainingQuestions--;

      update();
    }
  }

  Future<void> manageOceanBackgroundSound() async {
    print("in manage audio");
    print("audio player state :: ${audioPlayer?.state}");
    if (audioPlayer != null) {
      if (dashboardIndex.value == 0) {
        if (audioPlayer?.state == PlayerState.paused) {
          await audioPlayer?.resume();
        }
      } else {
        await audioPlayer?.pause();
      }
    }
  }

  Future<void> playOceanSound() async {
    print("in play audio");
    print("audio player state :: ${audioPlayer?.state}");
    if (audioPlayer != null) {
      log("ocean background sound started");
      await audioPlayer?.play(AssetSource(Gifs.oceanBackgroundSound),
          volume: 0.2);
    }
  }

  Future<void> stopOceanSound() async {
    print("in stop audio");
    print("audio player state :: ${audioPlayer?.state}");
    if (audioPlayer != null && audioPlayer?.state == PlayerState.playing) {
      await audioPlayer?.stop();
    }
  }

  Future<void> resumeOceanSound() async {
    print("in resume audio");
    print("audio player state :: ${audioPlayer?.state}");
    if (audioPlayer != null && audioPlayer?.state == PlayerState.paused) {
      await audioPlayer?.resume();
    }
  }

  Future<void> pauseOceanSound() async {
    print("in pause audio");
    print("audio player state :: ${audioPlayer?.state}");
    // if (audioPlayer != null && audioPlayer?.state == PlayerState.playing) {
    await audioPlayer?.pause();
    // }
  }

  // For quest screen
  // questQuizOninit() {
  //   player = AudioPlayer();

  //   player!.setReleaseMode(ReleaseMode.stop);

  //   _initStreams();

  //   WidgetsBinding.instance.addObserver(this);
  // }

  // Future<void> loadAudio(String url) async {
  //   final String audioUrl = Environment().config.audioUrl;

  //   String finalUrl = audioUrl + url;
  //   await player!.setSource(UrlSource(finalUrl));
  // }

  // void _initStreams() {
  //   player!.onDurationChanged.listen((newDuration) {
  //     duration.value = newDuration;
  //   });

  //   player!.onPositionChanged.listen((newPosition) {
  //     position.value = newPosition;
  //   });

  //   player!.onPlayerComplete.listen((_) {
  //     playerState.value = PlayerState.stopped;
  //     position.value = Duration.zero;
  //   });

  //   player!.onPlayerStateChanged.listen((newState) {
  //     playerState.value = newState;
  //   });
  // }

  // Future<void> play(String url) async {
  //   loadAudio(url);
  //   await player!.resume();
  //   playerState.value = PlayerState.playing;
  // }

  // Future<void> pause() async {
  //   await player!.pause();
  //   playerState.value = PlayerState.paused;
  // }

  // Future<void> togglePlayPause(String url) async {
  //   if (playerState.value == PlayerState.playing) {
  //     await pause();
  //   } else {
  //     await play(url);
  //   }
  // }

  // void initializePlayer() {
  //   player = AudioPlayer();
  //   player!.setReleaseMode(ReleaseMode.stop);
  //   _initStreams();
  // }

  /////////////
  ///InAppPurchase
  final InAppPurchase inAppPurchase = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> inApp;
  List<PurchaseDetails> purchases = [];
  final List<String> _kProductIdsAndroid = [
    "50_coins",
    // "100_coins",
    // "150_coins",
    // "200_coins",
    "200_coins_1",
    "500_coins",
    "1000_coins",
    // "1250_coins",
  ];
  final List<String> _kProductIdsIos = [
    "50_coins",
    // "100_coins",
    // "150_coins",
    "200_coins",

    "500_coins",
    "1000_coins",
    // "1250_coins",
  ];

  ///In APP Purchase

  Future<void> initStoreInfo() async {
    final bool isAvailable = await inAppPurchase.isAvailable();
    if (!isAvailable) {
      products = <ProductDetails>[];
      purchases = <PurchaseDetails>[];

      return;
    }

    if (Platform.isIOS) {
      inAppPurchase
          .getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
    }

    final ProductDetailsResponse productDetailResponse =
        await inAppPurchase.queryProductDetails(Platform.isIOS
            ? _kProductIdsIos.toSet()
            : _kProductIdsAndroid.toSet());
    if (productDetailResponse.error != null) {
      products = productDetailResponse.productDetails;
      purchases = <PurchaseDetails>[];

      return;
    }

    if (productDetailResponse.productDetails.isEmpty) {
      products = productDetailResponse.productDetails;
      purchases = <PurchaseDetails>[];

      return;
    }

    products = productDetailResponse.productDetails;
    print(products);
  }

  StreamSubscription<List<PurchaseDetails>> getInAppPurchaseStatus(
      int? badgeId) {
    final Stream<List<PurchaseDetails>> purchaseUpdated =
        inAppPurchase.purchaseStream;
    inApp = purchaseUpdated.listen((List<PurchaseDetails> purchaseDetailsList) {
      listenToPurchaseUpdated(purchaseDetailsList, badgeId);
      print(inApp);
    }, onDone: () {
      inApp.cancel();
    }, onError: (Object error) {
      // handle error here.
    });
    return inApp;
  }

  Future<void> listenToPurchaseUpdated(
      List<PurchaseDetails> purchaseDetailsList, int? badgeId) async {
    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      if (purchaseDetails.status == PurchaseStatus.pending) {
        // await inAppPurchase.completePurchase(purchaseDetails);
        break;
      } else if (purchaseDetails.status == PurchaseStatus.canceled) {
        print("error");
        break;
      } else {
        if (purchaseDetails.status == PurchaseStatus.error) {
          handleError(purchaseDetails.error!);
        } else if (purchaseDetails.status == PurchaseStatus.purchased) {
          final bool valid = await _verifyPurchase(purchaseDetails, badgeId);
          if (valid) {
            unawaited(deliverProduct(purchaseDetails));
          } else {
            _handleInvalidPurchase(purchaseDetails);
            return;
          }
          break;
        } else {
          BotToast.showText(text: "Error buying an item");
          break;
        }

        if (purchaseDetails.pendingCompletePurchase) {
          await inAppPurchase.completePurchase(purchaseDetails);
        }
        break;
      }
    }
  }

  deleteAccount() async {
    final response = await dashboardData.deleteAccount();
    if (response.statusCode == 200) {
      Api.singleton.sp.erase();
      BotToast.showText(text: "Account deleted Successfully");
      Get.offAllNamed(Routes.selectionScreen);
    }
  }

  Future<bool> _verifyPurchase(
      PurchaseDetails purchaseDetails, int? badgeId) async {
    if (purchaseDetails.status == PurchaseStatus.purchased) {
      if (badgeId != null) {
        buyPackage(badgeId);
        // await inAppPurchase.completePurchase(purchaseDetails);
      }
    }
    return Future<bool>.value(true);
  }

  void _handleInvalidPurchase(PurchaseDetails purchaseDetails) async {}

  Future<void> deliverProduct(PurchaseDetails purchaseDetails) async {
    purchases.add(purchaseDetails);
  }

  void handleError(IAPError error) {
    print("error");
  }

  buyPackage(productId) async {
    final response = await dashboardData.buyPackage(productId);
    if (response.statusCode == 200) {
      getTransactionHistory();
      getUserDetails();
      BotToast.showText(text: "Coins Purchased Successfully");
    }

    update();
  }

  ///InAppPurchase

  getAllOceans({bool noUpdate = false, bool fromCourses = false}) async {
    oceansModel = await dashboardData.getTopicOceans();
    // oceansModel!.data!.sort((a, b) => a.updatedAt!.compareTo(b.updatedAt!)); // commented this line
    if (noUpdate == false) {
      if (oceansModel!.data!.every((e) => e.isSelected!.value == false)) {
        selectOceanStage(
          oceansModel!.data!.first.id!,
          isProgressShow: true,
        );
        getAllOceans(noUpdate: true);
      } else {
        selectOceanStage(
            oceansModel!.data!
                .singleWhere((e) => e.isSelected!.value == true)
                .id!,
            isProgressShow: true,
            noUpdate: true);
      }
    }
    update();
  }

  Future getOceansStages(oceanId) async {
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

  selectOceanStage(
    int oceanId, {
    bool noUpdate = false,
    isProgressShow = true,
    bool fromCourses = false,
  }) async {
    getChallenges(oceanId);
    getQuest(oceanId);
    getLeaderBoard(oceanId);
    final response = await dashboardData.selectOceanStage(oceanId,
        isProgressShow: isProgressShow);
    if (response.statusCode == 200) {
      getAllOceans(noUpdate: true, fromCourses: fromCourses);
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
      await getOceansStages(oceanId);
      Get.back();
    }
  }

  addQuestionAnswer(int oceanId, int answerId, int questionId, int lessonId,
      int stageId) async {
    await dashboardData.addQuestionAnswer(
        oceanId, answerId, questionId, lessonId, stageId);
  }

  addQuestionAnswerMiniQuiz(int oceanId, int answerId, int questionId,
      int miniQuizId, int stageId) async {
    await dashboardData.addQuestionAnswerMiniQuiz(
        oceanId, answerId, questionId, miniQuizId, stageId);
  }

  ChallengesModel? challengesModel;
  ChallengesModel? questModel;

  getChallenges(oceanId) async {
    challengesModel = await dashboardData.getChallenges(oceanId);
    update();
  }

  var transactionHistoryModel = TransactionHistoryModel().obs;
  getTransactionHistory() async {
    transactionHistoryModel.value =
        await dashboardData.getTransactionHistory(1);
    update();
  }

  getTransactionHistoryWithPagination() async {
    try {
      if (!hasMoreItems.value) {
        BotToast.showText(
          text: "No more data",
        );
        return;
      }

      isLoading.value = true;
      print("Loading page: ${currentPage.value}");

      var result = await dashboardData.getTransactionHistory(currentPage.value);

      isLoading.value = false;

      if (result.data?.data?.isNotEmpty == true) {
        if (currentPage.value == 1) {
          transactionHistoryModel.value = result;
        } else {
          transactionHistoryModel.update((model) {
            model!.data!.data!.addAll(result.data!.data!);
            // model?.data?.addAll(result.data!.data!);
            print(transactionHistoryModel);
          });
        }
        currentPage.value++;
      } else {
        hasMoreItems.value = false;
        BotToast.showText(
          text: "No more data",
        );
      }
    } catch (error) {
      isLoading.value = false;
      print("Error fetching page: $error");
      // Optional: Handle error (e.g., show a snackbar)
    }
  }

  getQuest(oceanId) async {
    questModel = await dashboardData.getQuest(oceanId);
    if (questModel!.data!.data!.isNotEmpty) {
      if (questModel!.data!.data!.every((e) => e.userQuest == null)) {
        questModel!.data!.data![0].isActive = true;
        if (questModel!.data!.data!.length > 1) {
          questModel!.data!.data![1].isNextStage = true;
        }
      } else {
        int lastIndex = questModel!.data!.data!
            .lastIndexWhere((e) => e.isCompleted == true);
        if (lastIndex != -1) {
          if (questModel!.data!.data!.length > lastIndex + 1) {
            questModel!.data!.data![lastIndex + 1].isActive = true;
            if (questModel!.data!.data!.length > lastIndex + 2) {
              questModel!.data!.data![lastIndex + 2].isNextStage = true;
            }
          }
        }
        int index =
            questModel!.data!.data!.lastIndexWhere((e) => e.isActive == true);
        if (index != -1) {
          if (questModel!.data!.data!.length > index + 1) {
            questModel!.data!.data![index + 1].isNextStage = true;
          }
        }
      }
    }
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

  isCompleteMiniQuiz(int stageId, int oceanId, int miniQuizId,
      {int? time}) async {
    oceanCompletedModel = await dashboardData
        .isCompleteMiniQuiz(stageId, oceanId, miniQuizId, time: time);
    update();
    getUserDetails();
    // selectOceanStage(oceanId);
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
    if (type == "quest") {
      return await dashboardData.completeQuest(oceanId, questId, time);
    } else {
      return await dashboardData.completeChallenge(oceanId, questId, time);
    }
  }

  Future<form.Response> questAddQuestionAnswer(
    int oceanId,
    int lessonId,
    int stageId,
    String type,
    int questId,
  ) async {
    return await dashboardData.questAddQuestionAnswer(
        oceanId, lessonId, stageId, type, questId);
  }

  // List<StagesModelData> stageData = [];

  getAllStages(int stageId, int oceanId) async {
    // stageData.clear();
    stagesModel = await dashboardData.getAllStages(stageId, oceanId);
    // final d = await dashboardData.getAllStages(stageId, oceanId);
    // stageData = d.data!;
    // stagesModel!.data!.removeWhere((e) => e.isLessonComplete != null);
    update();
  }

  getMiniQuiz(int stageId, int oceanId) async {
    miniQuizModel = await dashboardData.getMiniQuiz(stageId, oceanId);
    print(miniQuizModel);
    // final d = await dashboardData.getAllStages(stageId, oceanId);
    // stageData = d.data!;
    // stagesModel!.data!.removeWhere((e) => e.isLessonComplete != null);
    update();
  }

  coinsDetect(int stageId, int oceanId) async {
    await dashboardData.coinsDetect(oceanId, stageId);
    getUserDetails();
  }

  QuestionsModel? questionsModel;
  questQA(int oceanId, String level, String type, int questId) async {
    questionsModel = await dashboardData.questQA(oceanId, level, type, questId);
    if (questionsModel != null) {
      if (questionsModel!.questions!.isNotEmpty) {
        int totalQuestions = questionsModel!.questions!.length;
        initializeQuestions(totalQuestions);
      }
    }
    update();
  }

  // miniQuestQA(int oceanId, int stageId) async {
  //   Question? questionsModel;
  //   questionsModel = await dashboardData.miniQuestQA(oceanId, stageId);
  //   miniQuizModel!.data!.question = questionsModel;
  //   // if (questionsModel != null) {
  //   //   if (questionsModel!.questions!.isNotEmpty) {
  //   //     int totalQuestions = questionsModel!.questions!.length;
  //   //     initializeQuestions(totalQuestions);
  //   //   }
  //   // }
  //   update();
  // }

  BadgesModel? badgesModel;
  bool wait = false;
  getBadges({fullUrl}) async {
    if (fullUrl == null) {
      badgesModel = await dashboardData.getBadges(fullUrl: fullUrl);
    } else {
      final model = await dashboardData.getBadges(fullUrl: fullUrl);
      badgesModel!.data!.data!.addAll(model.data!.data!);
      badgesModel!.data!.nextPageUrl = model.data!.nextPageUrl;
      wait = false;
    }
    Future.delayed(Duration(seconds: 2), () {
      wait = false;
    });

    update();
  }

  Future<SingleBadgeModel> getSingleBadge(int id) async {
    return await dashboardData.getSingleBadge(id);
  }

  CoinsModel? coinsModel;
  getCoinsData() async {
    coinsModel = await dashboardData.getCoinsData();

    update();
  }

  getUserDetails() async {
    final user = await dashboardData.getUserDetails();
    print("in getUserDetails :: ${user.name}");
    SingletonUser.singletonClass.setUser(user);
    print("in getUserDetails :: ${SingletonUser.singletonClass.getUser?.name}");
    userDetails = user;
    file.value = XFile(userDetails!.profilePicture!);
    update();
  }

  PackagesModel? packagesModel;

  getPackagesList() async {
    packagesModel = await dashboardData.getPackagesList();
    // for(int i =0; i < packagesModel!.data!.length; i++){
    //   getInAppPurchaseStatus(packagesModel!.data![i].id);
    // }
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
