import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:gic_mobile/config/firebase/realtime_database_handler.dart';
import 'package:gic_mobile/services/connectivity_check_service.dart';

import 'flutterfire_firebase_options.dart';

class FirebaseConfig {
  static Future<void> init() async {
    // don't do anything if no connection
    if (await ConnectivityCheckService.isNoConnection()) {
      return;
    }

    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    if (!kReleaseMode) {
      FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(false);
    }

    await FirebaseAppCheck.instance.activate();

    // await _setupDeviceToken(); // Replace with OneSignal
    // NotificationHandler.setup(); // Replace with OneSignal
    RealtimeDatabaseHandler.setup();
    // _setupTopic(); // Replace with OneSignal
    // _unsubscribeAllTopic(); // Replace with OneSignal
  }

  // static Future<void> _setupDeviceToken() async {
  //   final deviceToken = await FirebaseMessaging.instance.getToken() ?? '-';
  //   GetStorage().write(PrefKey.deviceToken, deviceToken);
  //   Utils.dPrint("Firebase Device Token: $deviceToken");
  // }

  // static Future<void> _setupTopic() async {
  //   final instance = FirebaseMessaging.instance;
  //
  //   if (kReleaseMode) {
  //     await instance.subscribeToTopic("global");
  //   } else {
  //     await instance.subscribeToTopic("global-dev");
  //   }
  // }

  // static Future<void> _unsubscribeAllTopic() async {
  //   final instance = FirebaseMessaging.instance;
  //
  //   if (kReleaseMode) {
  //     await instance.unsubscribeFromTopic("global");
  //   } else {
  //     await instance.unsubscribeFromTopic("global-dev");
  //   }
  // }

  static bool isFirebaseInitialized() => Firebase.apps.isNotEmpty;
}
