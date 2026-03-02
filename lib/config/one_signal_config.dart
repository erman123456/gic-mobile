import 'package:adjust_sdk/adjust.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/notification_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

class OneSignalConfig {
  static Future<void> init() async {
    final box = Hive.box('gic');
    if (kDebugMode) {
      OneSignal.shared.setLogLevel(OSLogLevel.error, OSLogLevel.error);
    }

    if (kReleaseMode) {
      OneSignal.shared.setAppId("b7812a0e-8d5f-4f4f-87ce-e98786a4cc7b");
    } else {
      OneSignal.shared.setAppId("903a196f-a605-4418-bc2c-46ee6f5bba93");
    }

    final deviceState = await OneSignal.shared.getDeviceState();
    final userId = deviceState?.userId;
    Utils.dPrint("OneSignal - User ID: $userId");

    if (userId != null) {
      // set device token
      box.put(PrefKey.oneSignalPlayerId, userId);
    }

    final pushToken = deviceState?.pushToken;
    Utils.dPrint("OneSignal - Push Token: $pushToken");

    if (pushToken != null) {
      // untuk uninstall tracking
      box.put(PrefKey.oneSignalPushToken, pushToken);
      Adjust.setPushToken(pushToken);
    }

    // We recommend removing the following code and instead using an In-App Message to prompt for notification permission
    OneSignal.shared.promptUserForPushNotificationPermission().then((accepted) {
      Utils.dPrint("OneSignal - Accepted permission: $accepted");
    });

    OneSignal.shared.setNotificationWillShowInForegroundHandler(
        (OSNotificationReceivedEvent event) {
      // Will be called whenever a notification is received in foreground
      // Display Notification, pass null param for not displaying the notification
      final data = event.notification.additionalData;
      if (data != null) {
        NotificationHandler.handleEmailVerification(data);
        NotificationHandler.handleUpdateWalletJournal(data);
      }

      event.complete(event.notification);
    });

    OneSignal.shared.setNotificationOpenedHandler(
        (OSNotificationOpenedResult result) async {
      // Will be called whenever a notification is opened/button pressed.
      final data = result.notification.additionalData;
      if (data != null) {
        // nunggu splash siap
        while (Get.currentRoute == Routes.splash) {
          await Utils.delay();
        }
        NotificationHandler.handleRoutes(data);
        NotificationHandler.handleEmailVerification(data);
        NotificationHandler.handleUpdateWalletJournal(data);
      }
    });

    // OneSignal.shared.setPermissionObserver((OSPermissionStateChanges changes) {
    //   // Will be called whenever the permission changes
    //   // (ie. user taps Allow on the permission prompt in iOS)
    // });

    OneSignal.shared.setSubscriptionObserver(
      (OSSubscriptionStateChanges changes) {
        // Will be called whenever the subscription changes
        // (ie. user gets registered with OneSignal and gets a user ID)
        final userId = changes.to.userId;
        if (userId != null) {
          Utils.dPrint("OneSignal - OnChanges User ID: $userId");

          box.put(PrefKey.oneSignalPlayerId, userId);
        }
      },
    );
  }
}
