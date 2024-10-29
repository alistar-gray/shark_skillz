// To parse this JSON data, do
//
//     final topicsModel = topicsModelFromJson(jsonString);

import 'dart:convert';

import 'package:get/get.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/dashboard/model/stagesData.dart';

TopicsModel topicsModelFromJson(String str) =>
    TopicsModel.fromJson(json.decode(str));

String topicsModelToJson(TopicsModel data) => json.encode(data.toJson());

class TopicsModel {
  bool? status;
  List<Question>? data;
  String? message;

  TopicsModel({
    this.status,
    this.data,
    this.message,
  });

  factory TopicsModel.fromJson(Map<String, dynamic> json) => TopicsModel(
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<Question>.from(
                json["data"]!.map((x) => Question.fromJson(x))),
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

class Answer {
  int? id;
  String? answer;
  int? questionId;
  int? stageId;
  int? lessonId;
  int? oceanId;
  RxString? isQuestionTrue;
  int? userId;
  String? image;
  RxBool? isSelected;
  RxInt? isCorrect;
  RxInt? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;

  Answer({
    this.id,
    this.answer,
    this.questionId,
    this.lessonId,
    this.oceanId,
    this.stageId,
    this.isQuestionTrue,
    this.userId,
    this.image,
    this.isSelected,
    this.isCorrect,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory Answer.fromJson(Map<String, dynamic> json) => Answer(
        id: json["id"],
        isSelected: false.obs,
        answer: json["answer"],
        lessonId: json["lesson_id"],
        oceanId: json["ocean_id"],
        isQuestionTrue: "check".obs,
        questionId: json["question_id"],
        stageId: json["stage_id"],
        userId: json["user_id"],
        image: json["image"] == null ? null : imageUrl + json["image"],
        isCorrect: int.parse(json["is_correct"].toString()).obs,
        isActive: int.parse(json["is_active"].toString()).obs,
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "answer": answer,
        "question_id": questionId,
        "stage_id": stageId,
        "user_id": userId,
        "image": image,
        "is_correct": isCorrect,
        "is_active": isActive,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
