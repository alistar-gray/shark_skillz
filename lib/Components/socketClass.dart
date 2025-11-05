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
    print('in connect socket');
    // mainSocket = io.io(
    //     socketUrl,
    //     OptionBuilder()
    //         .setTransports(['websocket', 'polling']).setAuth({}).build());

    mainSocket = io.io(socketUrl,
        OptionBuilder().setTransports(['websocket']).setAuth({}).build());

    mainSocket!.connect();

    mainSocket!.onError((e) {
      print('socket connect error :: ${e.toString()}');
    });

    mainSocket!.onConnect((_) {
      print('socket is connect');
    });

    showBadge();
    // newStoryAdded();
  }

  RxInt unseenNotificationsCount = 0.obs;

  showBadge() async {
    print("user id is :: ${Api().sp.read("id")}");
    // mainSocket!.off('popup-badge-${Api().sp.read("id")}', (data) {});
    mainSocket!.on('popup-badge-${Api().sp.read("id")}', (data) async {
      print("in socket :: on chal chal rha hai.");
      final badge = BadgesData.fromJson(data["badge"]);
      await Get.dialog(
        BadgePopup(
          title: badge.goalName!,
          img: badge.avatar!,
        ),

        barrierColor: Colors.transparent, // Avoid black screen
        barrierDismissible: false, // Prevent outside touch dismiss
        transitionDuration:
            const Duration(milliseconds: 300), // Smooth animation
      );
    });
  }
}
