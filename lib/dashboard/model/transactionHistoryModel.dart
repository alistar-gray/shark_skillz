import 'package:sharkSkills/Credentials/model/authModel.dart';
import 'package:sharkSkills/dashboard/model/packagesModel.dart';
import 'package:sharkSkills/linkModel.dart';

class TransactionHistoryModel {
  bool? status;
  Data? data;
  String? message;

  TransactionHistoryModel({
    this.status,
    this.data,
    this.message,
  });

  factory TransactionHistoryModel.fromJson(Map<String, dynamic> json) =>
      TransactionHistoryModel(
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
  List<TransactionHistoryData>? data;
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
        data: json["data"] == null
            ? []
            : List<TransactionHistoryData>.from(
                json["data"]!.map((x) => TransactionHistoryData.fromJson(x))),
        firstPageUrl: json["first_page_url"],
        from: json["from"],
        lastPage: json["last_page"],
        lastPageUrl: json["last_page_url"],
        links: json["links"] == null
            ? []
            : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
        nextPageUrl: json["next_page_url"],
        path: json["path"],
        perPage: json["per_page"],
        prevPageUrl: json["prev_page_url"],
        to: json["to"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "first_page_url": firstPageUrl,
        "from": from,
        "last_page": lastPage,
        "last_page_url": lastPageUrl,
        "links": links == null
            ? []
            : List<dynamic>.from(links!.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
        "path": path,
        "per_page": perPage,
        "prev_page_url": prevPageUrl,
        "to": to,
        "total": total,
      };
}

class TransactionHistoryData {
  int? id;
  int? userId;
  int? packageId;
  int? amount;
  DateTime? date;
  String? time;
  String? coinType;
  String? transactionType;
  String? transactionTypeLabel;
  String? type;
  DateTime? createdAt;
  DateTime? updatedAt;
  UserDetails? user;
  // PackagesData? package;

  TransactionHistoryData({
    this.id,
    this.userId,
    this.packageId,
    this.amount,
    this.date,
    this.time,
    this.coinType,
    this.transactionType,
    this.transactionTypeLabel,
    this.type,
    this.createdAt,
    this.updatedAt,
    this.user,
    // this.package,
  });

  factory TransactionHistoryData.fromJson(Map<String, dynamic> json) =>
      TransactionHistoryData(
        id: json["id"],
        userId: json["user_id"],
        packageId: json["package_id"],
        amount: json["amount"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        time: json["time"],
        coinType: json["coin_type"],
        transactionType: json["transaction_type"],
        transactionTypeLabel: json["transaction_type_label"],
        type: json["type"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        user: json["user"] == null ? null : UserDetails.fromJson(json["user"]),
        // package: json["package"] == null ? null : PackagesData.fromJson(json["package"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "package_id": packageId,
        "amount": amount,
        "date":
            "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
        "time": time,
        "coin_type": coinType,
        "transaction_type": transactionType,
        "transaction_type_label": transactionTypeLabel,
        "type": type,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "user": user?.toJson(),
        // "package": package?.toJson(),
      };
}
