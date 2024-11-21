class PackagesModel {
  final bool? status;
  final List<PackagesData>? data;
  final String? message;

  PackagesModel({
    this.status,
    this.data,
    this.message,
  });

  factory PackagesModel.fromJson(Map<String, dynamic> json) => PackagesModel(
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<PackagesData>.from(
                json["data"]!.map((x) => PackagesData.fromJson(x))),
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

class PackagesData {
  final int? id;
  final int? userId;
  final int? coins;
  final String? amount;
  final String? image;
  final String? description;
  final String? type;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  PackagesData({
    this.id,
    this.userId,
    this.coins,
    this.amount,
    this.image,
    this.description,
    this.type,
    this.createdAt,
    this.updatedAt,
  });

  factory PackagesData.fromJson(Map<String, dynamic> json) => PackagesData(
        id: json["id"],
        userId: json["user_id"],
        coins: json["coins"],
        amount: json["amount"],
        image: json["image"],
        description: json["description"],
        type: json["type"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "coins": coins,
        "amount": amount,
        "image": image,
        "description": description,
        "type": type,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
