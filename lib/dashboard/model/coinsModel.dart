
class CoinsModel {
  bool? status;
  CoinsData? data;
  String? message;

  CoinsModel({
    this.status,
    this.data,
    this.message,
  });

  factory CoinsModel.fromJson(Map<String, dynamic> json) => CoinsModel(
    status: json["status"],
    data: json["data"] == null ? null : CoinsData.fromJson(json["data"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data?.toJson(),
    "message": message,
  };
}

class CoinsData {
  int? totalPurchasedCoins;
  int? totalSpendingCoins;
  int? totalUserCoins;

  CoinsData({
    this.totalPurchasedCoins,
    this.totalSpendingCoins,
    this.totalUserCoins,
  });

  factory CoinsData.fromJson(Map<String, dynamic> json) => CoinsData(
    totalPurchasedCoins: json["total_purchased_coins"],
    totalSpendingCoins: json["total_spending_coins"],
    totalUserCoins: json["total_user_coins"],
  );

  Map<String, dynamic> toJson() => {
    "total_purchased_coins": totalPurchasedCoins,
    "total_spending_coins": totalSpendingCoins,
    "total_user_coins": totalUserCoins,
  };
}
