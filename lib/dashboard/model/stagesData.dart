// To parse this JSON data, do
//
//     final stagesModel = stagesModelFromJson(jsonString);

import 'dart:convert';

import 'package:sharkSkills/dashboard/model/oceansModel.dart';
import 'package:sharkSkills/intro/model/topicsModel.dart';

StagesModel stagesModelFromJson(String str) =>
    StagesModel.fromJson(json.decode(str));

String stagesModelToJson(StagesModel data) => json.encode(data.toJson());

class StagesModel {
  bool? status;
  List<StagesModelData>? data;
  String? message;

  StagesModel({
    this.status,
    this.data,
    this.message,
  });

  factory StagesModel.fromJson(Map<String, dynamic> json) => StagesModel(
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<StagesModelData>.from(
                json["data"]!.map((x) => StagesModelData.fromJson(x))),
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

class QuestionsModel {
  bool? status;
  List<Question>? questions;
  String? message;
  int? questId;
  QuestionsModel({
    this.status,
    this.questions,
    this.message,
    this.questId,
  });

  factory QuestionsModel.fromJson(Map<String, dynamic> json) => QuestionsModel(
        status: json["status"],
        questions: json["data"] == null
            ? []
            : List<Question>.from(
                json["data"]!.map((x) => Question.fromJson(x))),
        message: json["message"],
        questId: json["quest_id"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": questions == null
            ? []
            : List<dynamic>.from(questions!.map((x) => x.toJson())),
        "message": message,
        "quest_id": questId,
      };
}

class StagesModelData {
  int? id;
  int? oceanId;
  int? stageId;

  String? name;
  String? lessonAudio;
  dynamic image;
  String? description;
  int? isPublished;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic isLessonComplete;
  OceansData? ocean;
  List<Question>? questions;

  StagesModelData({
    this.id,
    this.oceanId,
    this.stageId,
    this.lessonAudio,
    this.name,
    this.image,
    this.description,
    this.isPublished,
    this.createdAt,
    this.updatedAt,
    this.isLessonComplete,
    this.ocean,
    this.questions,
  });

  factory StagesModelData.fromJson(Map<String, dynamic> json) =>
      StagesModelData(
        id: json["id"],
        oceanId: json["ocean_id"],
        stageId: json["stage_id"],
        name: json["name"],
        image: json["image"],
        lessonAudio: json["lesson_audio"],
        description: json["description"],
        isPublished: json["is_published"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        isLessonComplete: json["is_lesson_complete"],
        ocean:
            json["ocean"] == null ? null : OceansData.fromJson(json["ocean"]),
        questions: json["questions"] == null
            ? []
            : List<Question>.from(
                json["questions"]!.map((x) => Question.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "ocean_id": oceanId,
        "stage_id": stageId,
        "lesson_audio": lessonAudio,
        "name": name,
        "image": image,
        "description": description,
        "is_published": isPublished,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "is_lesson_complete": isLessonComplete,
        "ocean": ocean?.toJson(),
        "questions": questions == null
            ? []
            : List<dynamic>.from(questions!.map((x) => x.toJson())),
      };
}

class Question {
  int? id;
  int? qstNo;
  String? question;
  String? questionAudio;
  int? stageId;
  int? oceanId;
  int? wrongs;
  int? lessonId;
  dynamic type;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<Answer>? answers;

  Question({
    this.id,
    this.qstNo,
    this.question,
    this.questionAudio,
    this.wrongs,
    this.stageId,
    this.oceanId,
    this.lessonId,
    this.type,
    this.createdAt,
    this.updatedAt,
    this.answers,
  });

  factory Question.fromJson(Map<String, dynamic> json) => Question(
        id: json["id"],
        qstNo: json["qst_no"],
        wrongs: 0,
        question: json["question"],
        stageId: json["stage_id"],
        oceanId: json["ocean_id"],
        lessonId: json["lesson_id"],
        questionAudio: json["question_audio"],
        type: json["type"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        answers: json["answers"] == null
            ? []
            : List<Answer>.from(
                json["answers"]!.map((x) => Answer.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "qst_no": qstNo,
        "question": question,
        "question_audio": questionAudio,
        "stage_id": stageId,
        "ocean_id": oceanId,
        "lesson_id": lessonId,
        "type": type,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "answers": answers == null
            ? []
            : List<dynamic>.from(answers!.map((x) => x.toJson())),
      };
}
