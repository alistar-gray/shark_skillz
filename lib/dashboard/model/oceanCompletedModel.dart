// To parse this JSON data, do
//
//     final oceanCompletedModel = oceanCompletedModelFromJson(jsonString);

import 'dart:convert';

OceanCompletedModel oceanCompletedModelFromJson(String str) =>
    OceanCompletedModel.fromJson(json.decode(str));

String oceanCompletedModelToJson(OceanCompletedModel data) =>
    json.encode(data.toJson());

class OceanCompletedModel {
  bool? status;
  OceanCompletedData? data;
  String? message;

  OceanCompletedModel({
    this.status,
    this.data,
    this.message,
  });

  factory OceanCompletedModel.fromJson(Map<String, dynamic> json) =>
      OceanCompletedModel(
        status: json["status"],
        data: json["data"] == null
            ? null
            : OceanCompletedData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data?.toJson(),
        "message": message,
      };
}

class OceanCompletedData {
  int? id;
  int? userId;
  DateTime? startDateTime;
  DateTime? endDateTime;
  String? stars;
  String? accuracy;
  String? time;
  int? spendCoins;
  String? achievementType;
  int? achievementId;
  DateTime? createdAt;
  DateTime? updatedAt;
  Stage? stage;

  OceanCompletedData({
    this.id,
    this.userId,
    this.startDateTime,
    this.endDateTime,
    this.stars,
    this.accuracy,
    this.time,
    this.spendCoins,
    this.achievementType,
    this.achievementId,
    this.createdAt,
    this.updatedAt,
    this.stage,
  });

  factory OceanCompletedData.fromJson(Map<String, dynamic> json) =>
      OceanCompletedData(
        id: json["id"],
        userId: json["user_id"],
        startDateTime: json["start_date_time"] == null
            ? null
            : DateTime.parse(json["start_date_time"]),
        endDateTime: json["end_date_time"] == null
            ? null
            : DateTime.parse(json["end_date_time"]),
        stars: json["stars"],
        accuracy: json["accuracy"],
        time: json["time"],
        spendCoins: json["spend_coins"],
        achievementType: json["achievement_type"],
        achievementId: json["achievement_id"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        stage: json["stage"] == null ? null : Stage.fromJson(json["stage"]),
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
        "achievement_type": achievementType,
        "achievement_id": achievementId,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "stage": stage?.toJson(),
      };
}

class UserStars {
  int? id;
  int? userId;
  int? oceanId;
  int? stageId;
  int? miniQuizId;
  int? stars;
  DateTime? createdAt;
  DateTime? updatedAt;

  UserStars({
    this.id,
    this.userId,
    this.oceanId,
    this.stageId,
    this.miniQuizId,
    this.stars,
    this.createdAt,
    this.updatedAt,
  });

  factory UserStars.fromJson(Map<String, dynamic> json) => UserStars(
        id: json["id"],
        userId: json["user_id"],
        oceanId: json["ocean_id"],
        stageId: json["stage_id"],
        miniQuizId: json["mini_quiz_id"],
        stars: json["stars"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "ocean_id": oceanId,
        "stage_id": stageId,
        "mini_quiz_id": miniQuizId,
        "stars": stars,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class Stage {
  int? id;
  String? name;
  int? coinCost;
  String? time;
  dynamic userId;
  String? description;
  String? oceanType;
  int? oceanId;
  DateTime? createdAt;
  DateTime? updatedAt;

  Stage({
    this.id,
    this.name,
    this.coinCost,
    this.time,
    this.userId,
    this.description,
    this.oceanType,
    this.oceanId,
    this.createdAt,
    this.updatedAt,
  });

  factory Stage.fromJson(Map<String, dynamic> json) => Stage(
        id: json["id"],
        name: json["name"],
        coinCost: json["coin_cost"],
        time: json["time"],
        userId: json["user_id"],
        description: json["description"],
        oceanType: json["ocean_type"],
        oceanId: json["ocean_id"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "coin_cost": coinCost,
        "time": time,
        "user_id": userId,
        "description": description,
        "ocean_type": oceanType,
        "ocean_id": oceanId,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
