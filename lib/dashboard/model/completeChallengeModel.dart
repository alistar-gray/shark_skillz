// To parse this JSON data, do
//
//     final completeChallengeModel = completeChallengeModelFromJson(jsonString);

import 'dart:convert';

import 'package:sharkSkills/dashboard/model/challengesModel.dart';
import 'package:sharkSkills/dashboard/model/oceansModel.dart';
import 'package:sharkSkills/dashboard/view/quest.dart';

CompleteChallengeModel completeChallengeModelFromJson(String str) =>
    CompleteChallengeModel.fromJson(json.decode(str));

String completeChallengeModelToJson(CompleteChallengeModel data) =>
    json.encode(data.toJson());

class CompleteChallengeModel {
  bool? status;
  CompleteChallengeData? data;
  String? message;

  CompleteChallengeModel({
    this.status,
    this.data,
    this.message,
  });

  factory CompleteChallengeModel.fromJson(Map<String, dynamic> json) =>
      CompleteChallengeModel(
        status: json["status"],
        data: json["data"] == null
            ? null
            : CompleteChallengeData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data?.toJson(),
        "message": message,
      };
}

class CompleteChallengeData {
  int? id;
  int? oceanId;
  int? userId;
  int? questId;
  int? challengeId;
  int? time;
  String? accuracy;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  OceansData? ocean;
  ChallengesResult? quest;

  CompleteChallengeData({
    this.id,
    this.oceanId,
    this.userId,
    this.questId,
    this.challengeId,
    this.time,
    this.accuracy,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.ocean,
    this.quest,
  });

  factory CompleteChallengeData.fromJson(Map<String, dynamic> json) =>
      CompleteChallengeData(
        id: json["id"],
        oceanId: json["ocean_id"],
        userId: json["user_id"],
        questId: json["quest_id"],
        challengeId: json["challenge_id"],
        time: json["time"],
        accuracy: json["accuracy"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        ocean:
            json["ocean"] == null ? null : OceansData.fromJson(json["ocean"]),
        quest: json["quest"] == null
            ? json["challenge"] == null
                ? null
                : ChallengesResult.fromJson(json["challenge"])
            : ChallengesResult.fromJson(json["quest"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "ocean_id": oceanId,
        "user_id": userId,
        "quest_id": questId,
        "challenge_id": challengeId,
        "time": time,
        "accuracy": accuracy,
        "quest": quest?.toJson(),
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "ocean": ocean?.toJson(),
      };
}
