// To parse this JSON data, do
//
//     final completeChallengeModel = completeChallengeModelFromJson(jsonString);

import 'dart:convert';

import 'package:sharkSkills/dashboard/model/challengesModel.dart';
import 'package:sharkSkills/dashboard/model/leaderboardModel.dart';
import 'package:sharkSkills/dashboard/model/oceansModel.dart';
import 'package:sharkSkills/dashboard/view/quest.dart';

CompleteChallengeModel completeChallengeModelFromJson(String str) =>
    CompleteChallengeModel.fromJson(json.decode(str));

String completeChallengeModelToJson(CompleteChallengeModel data) =>
    json.encode(data.toJson());

class CompleteChallengeModel {
  bool? status;
  LeaderboardData? data;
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
            : LeaderboardData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data?.toJson(),
        "message": message,
      };
}

