// To parse this JSON data, do
//
//     final badgesModel = badgesModelFromJson(jsonString);

import 'dart:convert';

import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/linkModel.dart';

BadgesModel badgesModelFromJson(String str) => BadgesModel.fromJson(json.decode(str));

String badgesModelToJson(BadgesModel data) => json.encode(data.toJson());

class BadgesModel {
  bool? status;
  Data? data;
  String? message;

  BadgesModel({
    this.status,
    this.data,
    this.message,
  });

  factory BadgesModel.fromJson(Map<String, dynamic> json) => BadgesModel(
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
  int? currentPage;
  List<BadgesData>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Link>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  Data({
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

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    currentPage: json["current_page"],
    data: json["data"] == null ? [] : List<BadgesData>.from(json["data"]!.map((x) => BadgesData.fromJson(x))),
    firstPageUrl: json["first_page_url"],
    from: json["from"],
    lastPage: json["last_page"],
    lastPageUrl: json["last_page_url"],
    links: json["links"] == null ? [] : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
    nextPageUrl: json["next_page_url"],
    path: json["path"],
    perPage: json["per_page"],
    prevPageUrl: json["prev_page_url"],
    to: json["to"],
    total: json["total"],
  );

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "first_page_url": firstPageUrl,
    "from": from,
    "last_page": lastPage,
    "last_page_url": lastPageUrl,
    "links": links == null ? [] : List<dynamic>.from(links!.map((x) => x.toJson())),
    "next_page_url": nextPageUrl,
    "path": path,
    "per_page": perPage,
    "prev_page_url": prevPageUrl,
    "to": to,
    "total": total,
  };
}

class BadgesData {
  int? id;
  String? goalName;
  String? description;
  String? goalType;
  int? numberOfStages;
  dynamic numberOfOceans;
  dynamic numberOfChallenges;
  dynamic numberOfQuizzes;
  dynamic requiredSharkCoins;
  dynamic challengePoints;
  int? coinsReward;
  dynamic sourceId;
  String? level;
  String? avatar;
  String? avatarLock;
  int? userId;
  int? isGlobal;
  int? isChallengeQuest;
  int? isOceanQuest;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic userBadge;

  BadgesData({
    this.id,
    this.goalName,
    this.description,
    this.goalType,
    this.numberOfStages,
    this.numberOfOceans,
    this.numberOfChallenges,
    this.numberOfQuizzes,
    this.requiredSharkCoins,
    this.challengePoints,
    this.coinsReward,
    this.sourceId,
    this.level,
    this.avatar,
    this.avatarLock,
    this.userId,
    this.isGlobal,
    this.isChallengeQuest,
    this.isOceanQuest,
    this.createdAt,
    this.updatedAt,
    this.userBadge,
  });

  factory BadgesData.fromJson(Map<String, dynamic> json) => BadgesData(
    id: json["id"],
    goalName: json["goal_name"],
    description: json["description"],
    goalType: json["goal_type"],
    numberOfStages: json["number_of_stages"],
    numberOfOceans: json["number_of_oceans"],
    numberOfChallenges: json["number_of_challenges"],
    numberOfQuizzes: json["number_of_quizzes"],
    requiredSharkCoins: json["required_sharkcoins"],
    challengePoints: json["challenge_points"],
    coinsReward: json["coins_reward"],
    sourceId: json["source_id"],
    level: json["level"],
    avatar:imageUrl+ json["avatar"],
    avatarLock: imageUrl+ json["avatar_lock"],
    userId: json["user_id"],
    isGlobal: json["is_global"],
    isChallengeQuest: json["is_challenge_quest"],
    isOceanQuest: json["is_ocean_quest"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    userBadge: json["user_badge"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "goal_name": goalName,
    "description": description,
    "goal_type": goalType,
    "number_of_stages": numberOfStages,
    "number_of_oceans": numberOfOceans,
    "number_of_challenges": numberOfChallenges,
    "number_of_quizzes": numberOfQuizzes,
    "required_sharkcoins": requiredSharkCoins,
    "challenge_points": challengePoints,
    "coins_reward": coinsReward,
    "source_id": sourceId,
    "level": level,
    "avatar": avatar,
    "avatar_lock": avatarLock,
    "user_id": userId,
    "is_global": isGlobal,
    "is_challenge_quest": isChallengeQuest,
    "is_ocean_quest": isOceanQuest,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "user_badge": userBadge,
  };
}
