// To parse this JSON data, do
//
//     final singleBadgeModel = singleBadgeModelFromJson(jsonString);

import 'dart:convert';

import 'package:sharkSkills/dashboard/model/badgesModel.dart';

SingleBadgeModel singleBadgeModelFromJson(String str) => SingleBadgeModel.fromJson(json.decode(str));

String singleBadgeModelToJson(SingleBadgeModel data) => json.encode(data.toJson());

class SingleBadgeModel {
  bool? status;
  Data? data;
  String? message;

  SingleBadgeModel({
    this.status,
    this.data,
    this.message,
  });

  factory SingleBadgeModel.fromJson(Map<String, dynamic> json) => SingleBadgeModel(
    status: json["status"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data?.toJson(),
    "message": message,
  };
}

class Data {
  BadgesData? badge;
  int? completionPercentage;

  Data({
    this.badge,
    this.completionPercentage,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    badge: json["badge"] == null ? null : BadgesData.fromJson(json["badge"]),
    completionPercentage: json["completion_percentage"],
  );

  Map<String, dynamic> toJson() => {
    "badge": badge?.toJson(),
    "completion_percentage": completionPercentage,
  };
}

