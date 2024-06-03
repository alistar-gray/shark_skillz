import 'dart:io';

import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseConfig {
  static FirebaseOptions get platformOptions {
    if (Platform.isIOS || Platform.isMacOS) {
      // iOS and MacOS
      return const FirebaseOptions(
        appId: '1:31805142180:ios:43f2d166d38bd4277d2231',
        apiKey: 'AIzaSyAW2RMAZ4vMMl47Fyyk8-KgiXxxbsp8UfE',
        iosClientId:
            "874233972240-50h4r1ap43buplbck659csqgcvvkodpd.apps.googleusercontent.com",
        projectId: 'sharkskills-d4736',
        messagingSenderId: '31805142180',
        storageBucket: "sharkskills-d4736.appspot.com",
        iosBundleId: "com.gologonow.sharkSkills",
      );
    } else {
      // Android
      return const FirebaseOptions(
        appId: '1:31805142180:android:f817bbf4be3d0bb87d2231',
        apiKey: 'AIzaSyBWQOWs4-y7eenJ20eVzSRA_hs9JVEk5gc',
        projectId: 'sharkskills-d4736',
        messagingSenderId: '31805142180',
        storageBucket: "sharkskills-d4736.appspot.com",
        iosBundleId: "com.gologonow.sharkSkills",
      );
    }
  }
}
