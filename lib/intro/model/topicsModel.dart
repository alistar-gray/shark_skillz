// To parse this JSON data, do
//
//     final topicsModel = topicsModelFromJson(jsonString);

import 'dart:convert';

import 'package:get/get.dart';
import 'package:sharkSkills/Components/Dummy.dart';
import 'package:sharkSkills/Components/Network/API.dart';

TopicsModel topicsModelFromJson(String str) => TopicsModel.fromJson(json.decode(str));

String topicsModelToJson(TopicsModel data) => json.encode(data.toJson());

class TopicsModel {
  bool? status;
  List<TopicsData>? data;
  String? message;

  TopicsModel({
    this.status,
    this.data,
    this.message,
  });

  factory TopicsModel.fromJson(Map<String, dynamic> json) => TopicsModel(
    status: json["status"],
    data: json["data"] == null ? [] : List<TopicsData>.from(json["data"]!.map((x) => TopicsData.fromJson(x))),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "message": message,
  };
}

class TopicsData {
  int? id;
  int? qstNo;
  String? question;
  dynamic stageId;
  dynamic oceanId;
  String? type;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<Answer>? answers;

  TopicsData({
    this.id,
    this.qstNo,
    this.question,
    this.stageId,
    this.oceanId,
    this.type,
    this.createdAt,
    this.updatedAt,
    this.answers,
  });

  factory TopicsData.fromJson(Map<String, dynamic> json) => TopicsData(
    id: json["id"],
    qstNo: json["qst_no"],
    question: json["question"],
    stageId: json["stage_id"],
    oceanId: json["ocean_id"],
    type: json["type"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    answers: json["answers"] == null ? [] : List<Answer>.from(json["answers"]!.map((x) => Answer.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "qst_no": qstNo,
    "question": question,
    "stage_id": stageId,
    "ocean_id": oceanId,
    "type": type,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "answers": answers == null ? [] : List<dynamic>.from(answers!.map((x) => x.toJson())),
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
    isSelected:false.obs,
    answer: json["answer"],
    lessonId: json["lesson_id"],
    oceanId: json["ocean_id"],
    isQuestionTrue: "check".obs,
    questionId: json["question_id"],
    stageId: json["stage_id"],
    userId: json["user_id"],
    image:json["image"] == null?null: imageUrl+ json["image"],
    isCorrect: int.parse(json["is_correct"].toString()).obs,
    isActive: int.parse(json["is_active"].toString()).obs,
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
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
