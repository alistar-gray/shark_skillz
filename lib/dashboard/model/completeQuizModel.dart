// To parse this JSON data, do
//
//     final completeQuizModel = completeQuizModelFromJson(jsonString);

import 'dart:convert';

CompleteQuizModel completeQuizModelFromJson(String str) =>
    CompleteQuizModel.fromJson(json.decode(str));

String completeQuizModelToJson(CompleteQuizModel data) =>
    json.encode(data.toJson());

class CompleteQuizModel {
  bool? status;
  CompleteQuizData? data;
  String? message;

  CompleteQuizModel({
    this.status,
    this.data,
    this.message,
  });

  factory CompleteQuizModel.fromJson(Map<String, dynamic> json) =>
      CompleteQuizModel(
        status: json["status"],
        data: json["data"] == null
            ? null
            : CompleteQuizData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data?.toJson(),
        "message": message,
      };
}

class CompleteQuizData {
  int? id;
  int? userId;
  DateTime? startDateTime;
  DateTime? endDateTime;
  String? stars;
  String? accuracy;
  String? time;
  int? spendCoins;
  int? rewardCoins;
  int? oceanId;
  int? stageId;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic stage;

  CompleteQuizData({
    this.id,
    this.userId,
    this.startDateTime,
    this.endDateTime,
    this.stars,
    this.accuracy,
    this.time,
    this.spendCoins,
    this.rewardCoins,
    this.oceanId,
    this.stageId,
    this.createdAt,
    this.updatedAt,
    this.stage,
  });

  factory CompleteQuizData.fromJson(Map<String, dynamic> json) =>
      CompleteQuizData(
        id: json["id"],
        userId: json["user_id"],
        startDateTime: json["start_date_time"] == null
            ? null
            : DateTime.parse(json["start_date_time"]),
        endDateTime: json["end_date_time"] == null
            ? null
            : DateTime.parse(json["end_date_time"]),
        stars: json["stars"]?.toString(),
        accuracy: json["accuracy"] == null ? "0" : json["accuracy"]?.toString(),
        time: json["time"]?.toString(),
        spendCoins: json["spend_coins"],
        rewardCoins: json["reward_price"],
        oceanId: json["ocean_id"],
        stageId: json["stage_id"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        stage: json["stage"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "start_date_time": startDateTime?.toIso8601String(),
        "end_date_time": endDateTime?.toIso8601String(),
        "stars": stars,
        "accuracy": accuracy,
        "time": time,
        "spend_coins": spendCoins,
        "reward_price": rewardCoins,
        "ocean_id": oceanId,
        "stage_id": stageId,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "stage": stage,
      };
}
