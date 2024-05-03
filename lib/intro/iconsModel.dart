import 'package:get/get.dart';

class IconsModel {
  String image;
  String title;
  double progress;
  String percent;
  String time;
  String difficulty;
  RxBool isSelected;
  IconsModel({
    required this.image,
    required this.title,
    required this.isSelected,
    this.progress = 100,
    this.percent = "100%",
    this.time = "4 Hours",
    this.difficulty = "Beginner",
  });
}
