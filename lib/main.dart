import 'package:bot_toast/bot_toast.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/Components/Network/Url.dart';
import 'package:sharkSkills/Components/socketClass.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/dashboard/badge/badgeController.dart';
import 'package:sharkSkills/firebase_options.dart';

import 'dashboard/badge/badgePopupWidget.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  // await Motion.instance.initialize();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  // FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  const String environment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: Environment.production,
  );
  Environment().initConfig(environment);
  // if (!kIsWeb) {
  //   channel = const AndroidNotificationChannel(
  //       'high_importance_channel', // id
  //       'High Importance Notifications', // title
  //       description:
  //           'This channel is used for important notifications.', // description
  //       importance: Importance.max,
  //       enableVibration: true);

  //   flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  //   /// Create an Android Notification Channel.
  //   ///
  //   /// We use this channel in the `AndroidManifest.xml` file to override the
  //   /// default FCM channel to enable heads up notifications.
  //   await flutterLocalNotificationsPlugin
  //       .resolvePlatformSpecificImplementation<
  //           AndroidFlutterLocalNotificationsPlugin>()
  //       ?.createNotificationChannel(channel);

  //   /// Update the iOS foreground notification presentation options to allow
  //   /// heads up notifications.
  //   await FirebaseMessaging.instance
  //       .setForegroundNotificationPresentationOptions(
  //     alert: true,
  //     badge: true,
  //     sound: true,
  //   );
  //   await flutterLocalNotificationsPlugin
  //       .resolvePlatformSpecificImplementation<
  //           IOSFlutterLocalNotificationsPlugin>()
  //       ?.requestPermissions(
  //         alert: true,
  //         badge: true,
  //         sound: true,
  //       );
  //   await FirebaseMessaging.instance.requestPermission(
  //     alert: true,
  //     announcement: false,
  //     badge: true,
  //     carPlay: false,
  //     criticalAlert: false,
  //     provisional: false,
  //     sound: true,
  //   );
  // }

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    print(Api().sp.read("id"));
    SocketClass.singleton.connectSocket();
    super.initState();
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // Api.singleton.sp.erase();
    return GetMaterialApp(
      title: 'SharkSkillz',

      theme: ThemeData(
        colorScheme:
            ColorScheme.fromSeed(seedColor: DynamicColors.primaryColor),
        useMaterial3: true,
      ),
      navigatorObservers: [BotToastNavigatorObserver()],
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        child = ScrollConfiguration(
          behavior: MyBehavior(),
          child: BotToastInit()(context, child),
        );
        return Stack(
          children: [
            child,
            // Obx(() {
            //   final badgeController = Get.put(BadgeController());
            //   if (badgeController.currentBadge != false) {
            //     WidgetsBinding.instance.addPostFrameCallback((_) {
            //       // Get.dialog(
            //       //   BadgePopup(
            //       //     // badge: badgeController.currentBadge!,
            //       //     onDismiss: badgeController.clearBadge,
            //       //   ),
            //       // );
            //     });
            //   }
            //   return SizedBox.shrink();
            // }),
          ],
        );
        ;
      },
      // initialRoute: AppPages.initial,
      initialRoute: Routes.splashScreen,
      // initialRoute: Routes.dashboard,
      getPages: AppPages.routes,
    );
  }
}

class MyBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}
