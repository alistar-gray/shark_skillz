import 'package:sharkSkills/dashboard/model/oceansModel.dart';
import 'package:sharkSkills/dashboard/model/stagesData.dart';

class MiniQuizModel {
  bool? status;
  MiniQuizDataModel? data;
  String? message;

  MiniQuizModel({this.status, this.data, this.message});

  factory MiniQuizModel.fromJson(Map<String, dynamic> json) => MiniQuizModel(
        status: json["status"],
        data: json["data"] == null
            ? null
            : MiniQuizDataModel.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data?.toJson(),
        "message": message,
      };
}

class MiniQuizDataModel {
  int? id;
  int? oceanId;
  int? stageId;
  String? name;
  dynamic image;
  String? miniQuizAudio;
  String? description;
  int? totalQuestions;
  int? isPublished;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? correctQuestionAnswersCount;
  OceansData? ocean;
  Stage? stage;
  List<Question>? questions;
  dynamic userMiniQuiz;

  MiniQuizDataModel(
      {this.id,
      this.oceanId,
      this.stageId,
      this.name,
      this.miniQuizAudio,
      this.image,
      this.description,
      this.totalQuestions,
      this.isPublished,
      this.createdAt,
      this.updatedAt,
      this.correctQuestionAnswersCount,
      this.ocean,
      this.stage,
      this.userMiniQuiz,
      this.questions});

  factory MiniQuizDataModel.fromJson(Map<String, dynamic> json) =>
      MiniQuizDataModel(
        id: json["id"],
        oceanId: json["ocean_id"],
        stageId: json["stage_id"],
        name: json["name"],
        image: json["image"],
        description: json["description"],
        miniQuizAudio: json["mini_quiz_audio"],
        isPublished: json["is_published"],
        questions: json["questions"] == null
            ? []
            : List<Question>.from(
                json["questions"]!.map((x) => Question.fromJson(x))),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        ocean:
            json["ocean"] == null ? null : OceansData.fromJson(json["ocean"]),
        stage: json["stage"] == null ? null : Stage.fromJson(json["stage"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "ocean_id": oceanId,
        "stage_id": stageId,
        "mini_quiz_audio": miniQuizAudio,
        "name": name,
        "image": image,
        "description": description,
        "is_published": isPublished,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "questions": questions == null
            ? []
            : List<dynamic>.from(questions!.map((x) => x.toJson())),
        "ocean": ocean?.toJson(),
        "stage": stage?.toJson(),
        "total_questions": totalQuestions,
        "correct_question_answers_count": correctQuestionAnswersCount,
        "user_mini_quiz": userMiniQuiz,
      };
}

class Stage {
  int? id;
  String? name;
  int? coinCost;
  String? time;
  Null? userId;
  String? description;
  String? oceanType;
  int? oceanId;
  String? createdAt;
  String? updatedAt;

  Stage({
    this.id,
    this.name,
    this.coinCost,
    this.time,
    this.userId,
    this.description,
    this.oceanType,
    this.oceanId,
    this.createdAt,
    this.updatedAt,
  });

  factory Stage.fromJson(Map<String, dynamic> json) {
    return Stage(
      id: json['id'],
      name: json['name'],
      coinCost: json['coin_cost'],
      time: json['time'],
      userId: json['user_id'],
      description: json['description'],
      oceanType: json['ocean_type'],
      oceanId: json['ocean_id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'coin_cost': coinCost,
      'time': time,
      'user_id': userId,
      'description': description,
      'ocean_type': oceanType,
      'ocean_id': oceanId,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}



// import 'package:sharkSkills/dashboard/model/oceansModel.dart';

// class MiniQuizModel {
//   bool? status;
//   List<MiniQuizDataModel>? data;
//   String? message;

//   MiniQuizModel({this.status, this.data, this.message});

//   factory MiniQuizModel.fromJson(Map<String, dynamic> json) => MiniQuizModel(
//         status: json["status"],
//         data: json["data"] == null
//             ? []
//             : List<MiniQuizDataModel>.from(
//                 json["data"]!.map((x) => MiniQuizDataModel.fromJson(x))),
//         message: json["message"],
//       );

//   Map<String, dynamic> toJson() => {
//         "status": status,
//         "data": data == null
//             ? []
//             : List<dynamic>.from(data!.map((x) => x.toJson())),
//         "message": message,
//       };
// }

// class MiniQuizDataModel {
//   int? id;
//   int? oceanId;
//   int? stageId;
//   String? name;
//   dynamic image;
//   String? description;
//   int? totalQuestions;
//   int? isPublished;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   int? correctQuestionAnswersCount;
//   OceansData? ocean;
//   Stage? stage;
//   Null? userMiniQuiz;

//   MiniQuizDataModel(
//       {this.id,
//       this.oceanId,
//       this.stageId,
//       this.name,
//       this.image,
//       this.description,
//       this.totalQuestions,
//       this.isPublished,
//       this.createdAt,
//       this.updatedAt,
//       this.correctQuestionAnswersCount,
//       this.ocean,
//       this.stage,
//       this.userMiniQuiz});
//   factory MiniQuizDataModel.fromJson(Map<String, dynamic> json) =>
//       MiniQuizDataModel(
//         id: json["id"],
//         oceanId: json["ocean_id"],
//         stageId: json["stage_id"],
//         name: json["name"],
//         image: json["image"],
//         description: json["description"],
//         isPublished: json["is_published"],
//         createdAt: json["created_at"] == null
//             ? null
//             : DateTime.parse(json["created_at"]),
//         updatedAt: json["updated_at"] == null
//             ? null
//             : DateTime.parse(json["updated_at"]),
//         // isLessonComplete: json["is_lesson_complete"],
//         ocean:
//             json["ocean"] == null ? null : OceansData.fromJson(json["ocean"]),
//         // questions: json["questions"] == null
//         //     ? []
//         //     : List<Question>.from(
//         //         json["questions"]!.map((x) => Question.fromJson(x))),
//       );

//   // MiniQuizDataModel.fromJson(Map<String, dynamic> json) {
//   //   id = json['id'];
//   //   oceanId = json['ocean_id'];
//   //   stageId = json['stage_id'];
//   //   name = json['name'];
//   //   image = json['image'];
//   //   description = json['description'];
//   //   totalQuestions = json['total_questions'];
//   //   isPublished = json['is_published'];
//   //    createdAt: json["created_at"] == null
//   //           ? null
//   //           : DateTime.parse(json["created_at"]),
//   //       updatedAt: json["updated_at"] == null
//   //           ? null
//   //           : DateTime.parse(json["updated_at"]),
//   //   correctQuestionAnswersCount = json['correct_question_answers_count'];
//   //   ocean = json['ocean'] != null ? new Ocean.fromJson(json['ocean']) : null;
//   //   stage = json['stage'] != null ? new Stage.fromJson(json['stage']) : null;
//   //   userMiniQuiz = json['user_mini_quiz'];
//   // }
//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "ocean_id": oceanId,
//         "stage_id": stageId,
//         "name": name,
//         "image": image,
//         "description": description,
//         "is_published": isPublished,
//         "created_at": createdAt?.toIso8601String(),
//         "updated_at": updatedAt?.toIso8601String(),
//         // "is_lesson_complete": isLessonComplete,
//         "ocean": ocean?.toJson(),
//         "total_questions": totalQuestions,
//         "correct_question_answers_count": correctQuestionAnswersCount,
//         "user_mini_quiz": userMiniQuiz,
//         // "questions": questions == null
//         //     ? []
//         //     : List<dynamic>.from(questions!.map((x) => x.toJson())),
//       };
// }

// class Stage {
//   int? id;
//   String? name;
//   int? coinCost;
//   String? time;
//   Null? userId;
//   String? description;
//   String? oceanType;
//   int? oceanId;
//   String? createdAt;
//   String? updatedAt;

//   Stage(
//       {this.id,
//       this.name,
//       this.coinCost,
//       this.time,
//       this.userId,
//       this.description,
//       this.oceanType,
//       this.oceanId,
//       this.createdAt,
//       this.updatedAt});

//   Stage.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//     coinCost = json['coin_cost'];
//     time = json['time'];
//     userId = json['user_id'];
//     description = json['description'];
//     oceanType = json['ocean_type'];
//     oceanId = json['ocean_id'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['name'] = this.name;
//     data['coin_cost'] = this.coinCost;
//     data['time'] = this.time;
//     data['user_id'] = this.userId;
//     data['description'] = this.description;
//     data['ocean_type'] = this.oceanType;
//     data['ocean_id'] = this.oceanId;
//     data['created_at'] = this.createdAt;
//     data['updated_at'] = this.updatedAt;
//     return data;
//   }
// }
