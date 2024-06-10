// To parse this JSON data, do
//
//     final mainOceanModel = mainOceanModelFromJson(jsonString);

import 'dart:convert';

import 'package:sharkSkills/Credentials/model/authModel.dart';
import 'package:sharkSkills/dashboard/model/oceansModel.dart';
import 'package:sharkSkills/linkModel.dart';

MainOceanModel mainOceanModelFromJson(String str) => MainOceanModel.fromJson(json.decode(str));

String mainOceanModelToJson(MainOceanModel data) => json.encode(data.toJson());

class MainOceanModel {
  bool? status;
  OceanModelData? data;
  String? message;

  MainOceanModel({
    this.status,
    this.data,
    this.message,
  });

  factory MainOceanModel.fromJson(Map<String, dynamic> json) => MainOceanModel(
    status: json["status"],
    data: json["data"] == null ? null : OceanModelData.fromJson(json["data"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data?.toJson(),
    "message": message,
  };
}

class OceanModelData {
  int? currentPage;
  List<OceanModelResult>? data;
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

  OceanModelData({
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

  factory OceanModelData.fromJson(Map<String, dynamic> json) => OceanModelData(
    currentPage: json["current_page"],
    data: json["data"] == null ? [] : List<OceanModelResult>.from(json["data"]!.map((x) => OceanModelResult.fromJson(x))),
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

class OceanModelResult {
  int? id;
  int? userId;
  int? oceanId;
  String? createdAt;
  String? updatedAt;
  bool? userSelectedOcean;
  UserDetails? user;
  OceansData? ocean;

  OceanModelResult({
    this.id,
    this.userId,
    this.oceanId,
    this.createdAt,
    this.updatedAt,
    this.userSelectedOcean,
    this.user,
    this.ocean,
  });

  factory OceanModelResult.fromJson(Map<String, dynamic> json,{isTrue = false}) => OceanModelResult(
    id: json["id"],
    userId: json["user_id"],
    oceanId: json["ocean_id"] ?? json["source_id"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    userSelectedOcean: json["user_selected_ocean"] == null?isTrue :true,
    user: json["user"] == null ? null : UserDetails.fromJson(json["user"]),
    ocean: json["ocean"] == null ? null : OceansData.fromJson(json["ocean"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "ocean_id": oceanId,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "user_selected_ocean": userSelectedOcean,
    "user": user?.toJson(),
    "ocean": ocean?.toJson(),
  };
}


