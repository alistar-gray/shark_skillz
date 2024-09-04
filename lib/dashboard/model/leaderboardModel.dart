import 'dart:convert';
import 'package:sharkSkills/Credentials/model/authModel.dart';
import 'package:sharkSkills/dashboard/model/challengesModel.dart';
import 'package:sharkSkills/dashboard/model/oceansModel.dart';

LeaderboardModel leaderboardModelFromJson(String str) => LeaderboardModel.fromJson(json.decode(str));

String leaderboardModelToJson(LeaderboardModel data) => json.encode(data.toJson());

class LeaderboardModel {
  bool? status;
  List<LeaderboardData>? data;
  String? message;

  LeaderboardModel({
    this.status,
    this.data,
    this.message,
  });

  factory LeaderboardModel.fromJson(Map<String, dynamic> json) => LeaderboardModel(
    status: json["status"],
    data: json["data"] == null ? [] : List<LeaderboardData>.from(json["data"]!.map((x) => LeaderboardData.fromJson(x))),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "message": message,
  };
}

class LeaderboardData {
  int? id;
  int? userId;
  int? oceanId;
  int? challengeId;
  String? accuracy;
  int? time;
  String? status;
  String? score;

  int? position;
  String? createdAt;
  String? updatedAt;
  OceansData? ocean;
  ChallengesResult? challenge;
  UserDetails? user;

  LeaderboardData({
    this.id,
    this.userId,
    this.oceanId,
    this.challengeId,
    this.accuracy,
    this.time,
    this.status,
    this.score,
    this.position,
    this.createdAt,
    this.updatedAt,
    this.ocean,
    this.challenge,
    this.user,
  });

  factory LeaderboardData.fromJson(Map<String, dynamic> json) => LeaderboardData(
    id: json["id"],
    userId: json["user_id"],
    oceanId: json["ocean_id"],
    challengeId: json["challenge_id"],
    accuracy: json["accuracy"],
    time: json["time"],
    score: json["score"].toString(),
    status: json["status"],
    position: json["position"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    ocean: json["ocean"] == null ? null : OceansData.fromJson(json["ocean"]),
    challenge: json["quest"] == null
        ? json["challenge"] == null
        ? null
        : ChallengesResult.fromJson(json["challenge"])
        : ChallengesResult.fromJson(json["quest"]),
    user: json["user"] == null ? null : UserDetails.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "ocean_id": oceanId,
    "challenge_id": challengeId,
    "accuracy": accuracy,
    "time": time,
    "score": score,
    "status": status,
    "position": position,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "ocean": ocean?.toJson(),
    "challenge": challenge?.toJson(),
    "user": user?.toJson(),
  };
}



