import 'package:bot_toast/bot_toast.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/Network/Url.dart';
import 'package:sharkSkills/Routes/app_pages.dart';
import 'package:sharkSkills/config.dart';
import 'package:sharkSkills/firebase_options.dart';
import 'package:sharkSkills/notification.dart';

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

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // Api.singleton.sp.erase();
    return GetMaterialApp(
      title: 'SharkSkillz',

      theme: ThemeData(
        /// This is the theme of your application.
        ///
        /// TRY THIS: Try running your application with "flutter run". You'll see
        /// the application has a purple toolbar. Then, without quitting the app,
        /// try changing the seedColor in the colorScheme below to Colors.green
        /// and then invoke "hot reload" (save your changes or press the "hot
        /// reload" button in a Flutter-supported IDE, or press "r" if you used
        /// the command line to start the app).
        ///
        /// Notice that the counter didn't reset back to zero; the application
        /// state is not lost during the reload. To reset the state, use hot
        /// restart instead.
        ///
        /// This works for code too, not just values: Most code changes can be
        /// tested with just a hot reload.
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
        return child;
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
