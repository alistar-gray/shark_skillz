import 'dart:ffi';

import 'package:get/get.dart';

class BadgeController extends GetxController {
  // final Rx<Badge?> _currentBadge = Rx<Badge?>(null);
  RxBool _currentBadge = RxBool(false);

  // Badge? get currentBadge => _currentBadge.value;

  bool? get currentBadge => _currentBadge.value;

  void showBadge(
      // Badge badge
      bool isShow) {
    _currentBadge.value = isShow;
  }

  void clearBadge() {
    _currentBadge.value = false;
    // _currentBadge.value = null;
  }
}

class Badge {
  final String title;
  final String description;

  Badge({required this.title, required this.description});

  factory Badge.fromJson(Map<String, dynamic> json) {
    return Badge(
      title: json['title'],
      description: json['description'],
    );
  }
}
