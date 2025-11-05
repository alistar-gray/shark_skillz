import 'package:bot_toast/bot_toast.dart';
import 'package:get/get.dart' as getx;
import 'package:dio/dio.dart';
import 'package:get/get_core/get_core.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Credentials/controller/credentialController.dart';
import 'package:sharkSkills/Credentials/model/authModel.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/model/badgesModel.dart';
import 'package:sharkSkills/dashboard/model/challengesModel.dart';
import 'package:sharkSkills/dashboard/model/coinsModel.dart';
import 'package:sharkSkills/dashboard/model/completeChallengeModel.dart';
import 'package:sharkSkills/dashboard/model/completeQuizModel.dart';
import 'package:sharkSkills/dashboard/model/leaderboardModel.dart';
import 'package:sharkSkills/dashboard/model/mainOceanModel.dart';
import 'package:sharkSkills/dashboard/model/oceanStagesModel.dart';
import 'package:sharkSkills/dashboard/model/oceansModel.dart';
import 'package:sharkSkills/dashboard/model/packagesModel.dart';
import 'package:sharkSkills/dashboard/model/singleBadgeModel.dart';
import 'package:sharkSkills/dashboard/model/stagesData.dart';
import 'package:sharkSkills/dashboard/model/miniQuestModel.dart';
import 'package:sharkSkills/dashboard/model/transactionHistoryModel.dart';
import 'package:sharkSkills/singletonUser.dart';

class DashboardData {
  Future<OceansModel> getTopicOceans() async {
    final response = await Api.singleton.get(
      'oceans',
    );

    print("oceans :: ${response.toString()}");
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

  Future<OceanStagesModel> getOceansStages(oceanId) async {
    final response = await Api.singleton.get(
      'stages?ocean_id=${oceanId ?? Api.singleton.sp.read("oceanId")}',
    );
    if (response.statusCode == 200) {
      return OceanStagesModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<TransactionHistoryModel> getTransactionHistory(int page) async {
    final response = await Api.singleton.get(
      'transaction-history?page=$page',
    );
    if (response.statusCode == 200) {
      return TransactionHistoryModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<StagesModel> getAllStages(int stageId, int oceanId) async {
    final response = await Api.singleton.post({
      "ocean_id": oceanId,
      "stage_id": stageId,
    }, 'lessons', isProgressShow: true);
    if (response.statusCode == 200) {
      return StagesModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<MiniQuizModel> getMiniQuiz(int stageId, int oceanId) async {
    final response = await Api.singleton.post({
      "ocean_id": oceanId,
      "stage_id": stageId,
    }, 'mini-quiz', isProgressShow: true);
    if (response.statusCode == 200) {
      return MiniQuizModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<Response> buyPackage(productId) async {
    final response = await Api.singleton.post(
      {"package_id": productId},
      'buy-package',
    );
    if (response.statusCode == 200) {
      return response;
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<Response> dailyLogin() async {
    final response = await Api.singleton.post(
      {},
      'daily-login-track',
    );
    if (response.statusCode == 200) {
      return response;
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<Response> deleteAccount() async {
    final response = await Api.singleton.post(
      {},
      'delete-account/${Api.singleton.sp.read("id")}',
    );
    if (response.statusCode == 200) {
      return response;
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<QuestionsModel> questQA(
      int oceanId, String level, String type, int questId) async {
    Map challengeData = {
      "ocean_id": oceanId,
      "level": level,
      "type": type,
      "challenge_id": questId
    };
    Map questData = {
      "ocean_id": oceanId,
      "level": level,
      "type": type,
      "quest_id": questId
    };
    final response = await Api.singleton.post(
      type == "challenge" ? challengeData : questData,
      // {"ocean_id": oceanId, "level": level, "type": type, "quest_id": questId},
      'question-answers-quest',
      isProgressShow: true,
    );
    if (response.statusCode == 200) {
      return QuestionsModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<Question> miniQuestQA(
    int oceanId,
    int stageId,
  ) async {
    Map data = {
      "ocean_id": oceanId,
      "stage_id": stageId,
    };

    final response = await Api.singleton.post(
      data,
      // {"ocean_id": oceanId, "level": level, "type": type, "quest_id": questId},
      'question-answers',
      isProgressShow: true,
    );
    if (response.statusCode == 200) {
      return Question.fromJson(response.data["data"]);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<UserDetails> getUserDetails() async {
    final response = await Api.singleton.get(
      "other-user-profile/${Api.singleton.sp.read("id")}",
    );
    if (response.statusCode == 200) {
      return UserDetails.fromJson(response.data["data"]);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<CoinsModel> getCoinsData() async {
    final response = await Api.singleton.get(
      "total-coins",
    );
    if (response.statusCode == 200) {
      return CoinsModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<BadgesModel> getBadges({fullUrl}) async {
    final response = await Api.singleton.get("get-badges", fullUrl: fullUrl);
    if (response.statusCode == 200) {
      return BadgesModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<SingleBadgeModel> getSingleBadge(id) async {
    final response = await Api.singleton.get(
      "badge-by-id/$id",
    );
    if (response.statusCode == 200) {
      return SingleBadgeModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<PackagesModel> getPackagesList() async {
    final response = await Api.singleton.get(
      "packages",
    );
    if (response.statusCode == 200) {
      return PackagesModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<Response> selectOceanStage(int oceanId,
      {isProgressShow = false}) async {
    final response = await Api.singleton.post(
        {"ocean_id": oceanId}, 'user-selected-option',
        isProgressShow: isProgressShow
        // isProgressShow: true
        );
    if (response.statusCode == 200) {
      Api.singleton.sp.write("oceanId", response.data["data"]["id"]);
      return response;
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<ChallengesModel> getChallenges(oceanId) async {
    final response = await Api.singleton
        .get('challenges', queryParameters: {"ocean_id": oceanId});
    if (response.statusCode == 200) {
      return ChallengesModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<ChallengesModel> getQuest(oceanId) async {
    final response = await Api.singleton
        .get('quests', queryParameters: {"ocean_id": oceanId});
    if (response.statusCode == 200) {
      return ChallengesModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<LeaderboardModel> getLeaderBoard(oceanId) async {
    final response = await Api.singleton
        .get('leaderboard', queryParameters: {"ocean_id": oceanId});
    if (response.statusCode == 200) {
      return LeaderboardModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<Response> coinsDetect(int oceanId, int stageId) async {
    print("in coinsDetect :: 2");
    final response = await Api.singleton.post(
      {
        "ocean_id": oceanId,
        "stage_id": stageId,
      },
      'start-quiz-deduct-coins',
      // isProgressShow: true
    );
    if (response.statusCode == 200) {
      return response;
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<Response> completeLesson(
      int oceanId, int lessonId, int stageId) async {
    print("ocean_id $oceanId");
    print("lesson_id $lessonId");
    print("stage_id $stageId");
    final response = await Api.singleton.post(
      {
        "ocean_id": oceanId,
        "lesson_id": lessonId,
        "stage_id": stageId,
      },
      'is-complete-lesson',
      // isProgressShow: true
    );
    if (response.statusCode == 200) {
      return response;
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<CompleteChallengeModel> completeQuest(
      int oceanId, int questId, int time) async {
    final response = await Api.singleton.post({
      "ocean_id": oceanId,
      "quest_id": questId,
      "time": time,
    }, 'is-complete-quest', isProgressShow: true);
    if (response.statusCode == 200) {
      return CompleteChallengeModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<CompleteChallengeModel> completeChallenge(
      int oceanId, int questId, int time) async {
    final response = await Api.singleton.post({
      "ocean_id": oceanId,
      "challenge_id": questId,
      "time": time,
    }, 'is-complete-challenge', isProgressShow: true);
    if (response.statusCode == 200) {
      return CompleteChallengeModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<CompleteQuizModel> isCompleteQuiz(int stageId, int oceanId,
      {int? time}) async {
    final response = await Api.singleton.post(
      {
        "ocean_id": oceanId,
        "stage_id": stageId,
        if (time != 0) "time": time,
      },
      'is-complete-quiz',
    );
    if (response.statusCode == 200) {
      return CompleteQuizModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<CompleteQuizModel?> isCompleteMiniQuiz(
      int stageId, int oceanId, int miniQuizId,
      {int? time}) async {
    print("is complete mini quiz :: ${{
      "ocean_id": oceanId,
      "stage_id": stageId,
      "mini_quiz_id": miniQuizId,
      if (time != 0) "time": time,
    }}");

    final response = await Api.singleton.post(
      {
        "ocean_id": oceanId,
        "stage_id": stageId,
        "mini_quiz_id": miniQuizId,
        if (time != 0) "time": time,
      },
      'is-complete-mini-quiz',
    );

    print("isCompleteMiniQuiz statusCode :: ${response.statusCode}");
    print("isCompleteMiniQuiz response ::${response}");

    // if (response.statusCode == 200) {
    //   return CompleteQuizModel.fromJson(response.data);
    // } else {
    //   print("in isCompleteMiniQuiz exception");
    //   throw Exception(response.statusMessage);
    // }

    try {
      if (response.statusCode == 200) {
        return CompleteQuizModel.fromJson(response.data);
      } else {
        BotToast.showText(text: response["message"]);
      }
    } catch (e) {
      print("in isCompleteMiniQuiz exception :: ${e.toString()}");
      return null;
    }
  }

  Future<Response> addQuestionAnswer(int oceanId, int answerId, int questionId,
      int lessonId, int stageId) async {
    final response = await Api.singleton.post(
      {
        "ocean_id": oceanId,
        "answer_id": answerId,
        "question_id": questionId,
        "lesson_id": lessonId,
        "stage_id": stageId,
      },
      'add-question-answers',
    );
    if (response.statusCode == 200) {
      return response;
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<Response> addQuestionAnswerMiniQuiz(int oceanId, int answerId,
      int questionId, int miniQuizId, int stageId) async {
    print("hit add-question-answers-mini-quiz");
    final response = await Api.singleton.post(
      {
        "ocean_id": oceanId,
        "answer_id": answerId,
        "question_id": questionId,
        "mini_quiz_id": miniQuizId,
        "stage_id": stageId,
      },
      'add-question-answers-mini-quiz',
    );
    if (response.statusCode == 200) {
      return response;
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<Response> questAddQuestionAnswer(int oceanId, int answerId,
      int questionId, String type, int questId) async {
    final response = await Api.singleton.post(
      {
        "ocean_id": oceanId,
        "answer_id": answerId,
        "question_id": questionId,
        "type": type,
        "quest_id": questId,
      },
      'add-question-answers-quest',
    );
    if (response.statusCode == 200) {
      return response;
    } else {
      throw Exception(response.statusMessage);
    }
  }

  Future<Response> logout() async {
    final response = await Api.singleton.post(
      {},
      'logout',
    );
    if (response.statusCode == 200) {
      Api.singleton.sp.erase();
      Api.singleton.sp.write("isIntro", true);
      Api.singleton.sp.write("guest", false);

      if (SingletonUser.singletonClass.user?.signupPlatform != "app") {
        await Get.put(CredentialController()).social_sign_out();
        // await Get.find<CredentialController>().social_sign_out();
      }
      getx.Get.offAllNamed(Routes.selectionScreen);
      return response;
    } else {
      throw Exception(response.statusMessage);
    }
  }
}
