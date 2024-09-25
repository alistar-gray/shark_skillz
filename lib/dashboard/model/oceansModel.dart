// To parse this JSON data, do
//
//     final oceansModel = oceansModelFromJson(jsonString);

import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:sharkSkills/Components/Network/API.dart';

OceansModel oceansModelFromJson(String str) => OceansModel.fromJson(json.decode(str));

String oceansModelToJson(OceansModel data) => json.encode(data.toJson());

class OceansModel {
  bool? status;
  List<OceansData>? data;
  String? message;

  OceansModel({
    this.status,
    this.data,
    this.message,
  });

  factory OceansModel.fromJson(Map<String, dynamic> json) => OceansModel(
    status: json["status"],
    data: json["data"] == null ? [] : List<OceansData>.from(json["data"]!.map((x) => OceansData.fromJson(x))),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "message": message,
  };
}

class OceansData {
  int? id;
  String? name;
  String? image;
  String? level;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? percentage;
  RxBool? isSelected;

  OceansData({
    this.id,
    this.name,
    this.image,
    this.level,
    this.createdAt,
    this.updatedAt,
    this.percentage,
    this.isSelected,
  });

  factory OceansData.fromJson(Map<String, dynamic> json,{isTrue = false}) => OceansData(
    id: json["id"],
    name: json["name"],
    image:json["image"] == null?null: imageUrl+ json["image"],
    level: json["level"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    percentage: json["completion_percentage"] == null?"":json["completion_percentage"]["percentage"]?.toString(),
    isSelected:json["user_selected_option"] == null? false.obs:true.obs,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "image": image,
    "level": level,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "percentage": percentage,
  };
}
