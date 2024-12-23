import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;
import 'package:socket_io_client/socket_io_client.dart';

import '../dashboard/badge/badgeController.dart';
import '../dashboard/badge/badgePopupWidget.dart';
import '../dashboard/model/badgesModel.dart';

class SocketClass {
  io.Socket? mainSocket;

  static final SocketClass singleton = SocketClass._internal();
  factory SocketClass() {
    return singleton;
  }

  SocketClass._internal();

  connectSocket() {
    mainSocket = io.io(
        socketUrl,
        OptionBuilder()
            .setTransports(['websocket', 'polling']).setAuth({}).build());

    mainSocket!.connect();

    mainSocket!.onConnect((_) {
      print('socket is connect');
    });

    notificationStatus();
    // newStoryAdded();
  }

  RxInt unseenNotificationsCount = 0.obs;
  notificationStatus() {
    mainSocket!.off('popup-badge-${Api().sp.read("id")}', (data) {});
    mainSocket!.on('popup-badge-${Api().sp.read("id")}', (data) {
      final badge = BadgesData.fromJson(data);
      Get.dialog(
        BadgePopup(
          title: "badge.goalName!",
          description: "badge.description!",
          // onDismiss: badgeController.clearBadge,
        ),
        barrierColor: Colors.transparent, // Avoid black screen
        barrierDismissible: false, // Prevent outside touch dismiss
        transitionDuration:
            const Duration(milliseconds: 300), // Smooth animation
      );
      // badgeController.showBadge(badge);
      // count.value = data;
      print("Username Data: ${data}");
    });
  }
}
