// To parse this JSON data, do
//
//     final oceanStagesModel = oceanStagesModelFromJson(jsonString);

import 'dart:convert';

import 'package:sharkSkills/dashboard/model/oceanCompletedModel.dart';

OceanStagesModel oceanStagesModelFromJson(String str) =>
    OceanStagesModel.fromJson(json.decode(str));

String oceanStagesModelToJson(OceanStagesModel data) =>
    json.encode(data.toJson());

class OceanStagesModel {
  bool? status;
  List<OceanStagesData>? data;
  String? message;

  OceanStagesModel({
    this.status,
    this.data,
    this.message,
  });

  factory OceanStagesModel.fromJson(Map<String, dynamic> json) =>
      OceanStagesModel(
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<OceanStagesData>.from(
                json["data"]!.map((x) => OceanStagesData.fromJson(x))),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "message": message,
      };
}

class OceanStagesData {
  int? id;
  int? activeStars;
  String? name;
  int? coinCost;
  String? stage;
  int? stageNumber;
  String? time;
  dynamic userId;
  String? description;
  String? oceanType;
  int? oceanId;
  String? createdAt;
  String? updatedAt;
  bool? isActive;
  bool? isCompleted;
  bool? isNextStage;
  OceanCompletedData? isStageComplete;
  UserStars? userStars;

  OceanStagesData({
    this.id,
    this.activeStars,
    this.stageNumber,
    this.name,
    this.stage,
    this.coinCost,
    this.time,
    this.userId,
    this.description,
    this.oceanType,
    this.oceanId,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.isCompleted,
    this.userStars,
    this.isNextStage,
    this.isStageComplete,
  });

  factory OceanStagesData.fromJson(Map<String, dynamic> json) =>
      OceanStagesData(
        id: json["id"],
        activeStars: 0,
        name: json["name"],
        stage: json["name"].toString().split(" ").last,
        stageNumber: json["stage_number"],
        coinCost: json["coin_cost"],
        time: json["time"],
        isActive: json["is_stage_complete"] == null ? false : true,
        isCompleted: json["is_stage_complete"] == null ? false : true,
        isNextStage: false,
        userId: json["user_id"],
        description: json["description"],
        oceanType: json["ocean_type"],
        oceanId: json["ocean_id"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        isStageComplete: json["is_stage_complete"] == null
            ? null
            : OceanCompletedData.fromJson(json["is_stage_complete"]),
        userStars: json["user_stars"] == null
            ? null
            : UserStars.fromJson(json["user_stars"]),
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
        "created_at": createdAt,
        "updated_at": updatedAt,
        "is_stage_complete": isStageComplete,
        "stage_number": stageNumber,
        "user_stars": userStars
      };
}
