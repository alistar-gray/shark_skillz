// To parse this JSON data, do
//
//     final authModel = authModelFromJson(jsonString);

import 'dart:convert';

import 'package:get/get.dart';
import 'package:sharkSkills/Components/Dummy.dart';
import 'package:sharkSkills/Components/Network/API.dart';

AuthModel authModelFromJson(String str) => AuthModel.fromJson(json.decode(str));

String authModelToJson(AuthModel data) => json.encode(data.toJson());

class AuthModel {
  bool? status;
  Data? data;
  String? message;

  AuthModel({
    this.status,
    this.data,
    this.message,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) => AuthModel(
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
  String? tokenType;
  String? token;
  UserDetails? userDetails;

  Data({
    this.tokenType,
    this.token,
    this.userDetails,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        tokenType: json["token_type"],
        token: json["token"],
        userDetails: json["user_details"] == null
            ? null
            : UserDetails.fromJson(json["user_details"]),
      );

  Map<String, dynamic> toJson() => {
        "token_type": tokenType,
        "token": token,
        "user_details": userDetails?.toJson(),
      };
}

class UserDetails {
  int? id;
  String? name;
  String? email;
  String? country;
  int? isAgreed;
  int? isTopic;
  int? isExistingUuser;
  RxInt? totalCoins;
  String? flag;
  int? dailyStreakCount;
  String? signupPlatform;
  String? platformId;
  String? emailVerifiedAt;
  String? createdAt;
  String? updatedAt;
  String? profilePicture;

  UserDetails({
    this.id,
    this.name,
    this.email,
    this.country,
    this.isAgreed,
    this.totalCoins,
    this.flag,
    this.signupPlatform,
    this.dailyStreakCount,
    this.platformId,
    this.isTopic,
    this.isExistingUuser,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
    this.profilePicture,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) => UserDetails(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        isTopic: json["is_topic"] ?? 0,
        isExistingUuser: json["is_existing_user"],
        country: json["country"],
        totalCoins: json["total_coins"] == null
            ? 0.obs
            : int.parse(json["total_coins"].toString()).obs,
        isAgreed: json["is_agreed"],
        flag: json["flag"],
        signupPlatform: json["signup_platform"],
        platformId: json["platform_id"],
        emailVerifiedAt: json["email_verified_at"],
        createdAt: json["created_at"],
        dailyStreakCount: json["daily_streak_count"] == null
            ? null
            : json["daily_streak_count"],
        updatedAt: json["updated_at"],
        profilePicture: json["profile_picture"] == null
            ? dummyProfile
            : json["profile_picture"]["media_path"].toString().contains("http")
                ? json["profile_picture"]["media_path"]
                : imageUrl + json["profile_picture"]["media_path"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "is_topic": isTopic,
        "is_existing_user": isExistingUuser,
        "email": email,
        "country": country,
        "is_agreed": isAgreed,
        "flag": flag,
        "signup_platform": signupPlatform,
        "daily_streak_count": dailyStreakCount,
        "platform_id": platformId,
        "email_verified_at": emailVerifiedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "profile_picture": profilePicture,
      };
}
