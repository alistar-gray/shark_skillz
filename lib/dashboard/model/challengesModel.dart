// To parse this JSON data, do
//
//     final challengesModel = challengesModelFromJson(jsonString);

import 'dart:convert';

import 'package:sharkSkills/dashboard/model/oceansModel.dart';
import 'package:sharkSkills/linkModel.dart';

ChallengesModel challengesModelFromJson(String str) =>
    ChallengesModel.fromJson(json.decode(str));

String challengesModelToJson(ChallengesModel data) =>
    json.encode(data.toJson());

class ChallengesModel {
  bool? status;
  ChallengesData? data;
  String? message;

  ChallengesModel({
    this.status,
    this.data,
    this.message,
  });

  factory ChallengesModel.fromJson(Map<String, dynamic> json) =>
      ChallengesModel(
        status: json["status"],
        data:
            json["data"] == null ? null : ChallengesData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data?.toJson(),
        "message": message,
      };
}

class ChallengesData {
  int? currentPage;
  List<ChallengesResult>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Link>? links;
  dynamic nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  ChallengesData({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory ChallengesData.fromJson(Map<String, dynamic> json) => ChallengesData(
        currentPage: json["current_page"],
        data: json["data"] == null
            ? []
            : List<ChallengesResult>.from(
                json["data"]!.map((x) => ChallengesResult.fromJson(x))),
        firstPageUrl: json["first_page_url"],
        from: json["from"],
        lastPage: json["last_page"],
        lastPageUrl: json["last_page_url"],
        links: json["links"] == null
            ? []
            : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
        nextPageUrl: json["next_page_url"],
        path: json["path"],
        perPage: json["per_page"],
        prevPageUrl: json["prev_page_url"],
        to: json["to"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "first_page_url": firstPageUrl,
        "from": from,
        "last_page": lastPage,
        "last_page_url": lastPageUrl,
        "links": links == null
            ? []
            : List<dynamic>.from(links!.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
        "path": path,
        "per_page": perPage,
        "prev_page_url": prevPageUrl,
        "to": to,
        "total": total,
      };
}

class ChallengesResult {
  int? id;
  int? oceanId;
  int? userId;
  String? title;
  String? level;
  String? status;
  int? time;
  int? rewardPrice;
  int? questionsCount;
  int? correctAnswer;
  String? description;
  String? createdAt;
  String? updatedAt;
  dynamic userChallenge;
  dynamic userQuest;
  OceansData? ocean;
  bool? isActive;
  bool? isCompleted;
  bool? isNextStage;
  int? totalQuestions;
  ChallengesResult({
    this.id,
    this.oceanId,
    this.userId,
    this.title,
    this.level,
    this.status,
    this.time,
    this.rewardPrice,
    this.questionsCount,
    this.totalQuestions,
    this.description,
    this.correctAnswer,
    this.createdAt,
    this.updatedAt,
    this.userChallenge,
    this.userQuest,
    this.ocean,
    this.isActive,
    this.isCompleted,
    this.isNextStage,
  });

  factory ChallengesResult.fromJson(Map<String, dynamic> json) =>
      ChallengesResult(
        id: json["id"],
        oceanId: json["ocean_id"],
        userId: json["user_id"],
        title: json["title"],
        level: json["level"],
        status: json["status"],
        time: json["time"],
        isActive: json["user_quest"] == null ? false : true,
        isCompleted: json["user_quest"] == null ? false : true,
        isNextStage: false,
        rewardPrice: json["reward_price"],
        questionsCount: json["questions_count"],
        description: json["description"],
        correctAnswer: json["correct_question_answers_count"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        userChallenge: json["user_challenge"],
        userQuest: json["user_quest"],
        totalQuestions: json["total_questions"],
        ocean:
            json["ocean"] == null ? null : OceansData.fromJson(json["ocean"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "ocean_id": oceanId,
        "user_id": userId,
        "title": title,
        "level": level,
        "status": status,
        "time": time,
        "reward_price": rewardPrice,
        "questions_count": questionsCount,
        "description": description,
        "correct_question_answers_count": correctAnswer,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "user_challenge": userChallenge,
        "user_quest": userQuest,
        "total_questions": totalQuestions,
        "ocean": ocean?.toJson(),
      };
}
