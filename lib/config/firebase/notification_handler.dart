import 'package:get/get.dart';
import 'package:gic_mobile/config/adjust_config.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/notification_route_entity.dart';
import 'package:gic_mobile/pages/wallet/presentation/controllers/wallet_controller.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:hive_flutter/hive_flutter.dart';

class NotificationHandler {
  // static void setup() {
  //   // FlutterLocalNotificationsPlugin()
  //   //     .resolvePlatformSpecificImplementation<
  //   //         AndroidFlutterLocalNotificationsPlugin>()
  //   //     ?.requestPermission();

  //   // when app is on foreground
  //   FirebaseMessaging.onMessage.listen((RemoteMessage message) {
  //     final notification = message.notification;
  //     if (notification != null) {
  //       openRoute(data) async {
  //         final payload = data.payload;
  //         if (payload == null) return;
  //         try {
  //           handleRoutes(jsonDecode(payload));
  //         } on FormatException catch (_) {
  //           errorSnackbar('error.backend'.tr);
  //         }
  //       }

  //       LocalNotification.notificationHandler(
  //         notification,
  //         LocalNotification.defaultChannel,
  //         payload: jsonEncode(message.data),
  //         onDidReceiveNotificationResponse: openRoute,
  //         onDidReceiveBackgroundNotificationResponse: openRoute,
  //       );
  //     }

  //     final data = message.data;
  //     if (data.isNotEmpty) {
  //       handleEmailVerification(data);
  //       handleUpdateWalletJournal(data);
  //     }
  //   });

  //   // on press notification when app is on background
  //   FirebaseMessaging.onMessageOpenedApp.listen((message) {
  //     final data = message.data;
  //     if (data.isNotEmpty) {
  //       handleEmailVerification(data);
  //       handleUpdateWalletJournal(data);
  //       handleRoutes(data);
  //     }
  //   });
  // }

  static Future<void> handleEmailVerification(
    Map<String, dynamic> data,
  ) async {
    final box = Hive.box('gic');
    if (data.containsKey('is_email_verified')) {
      final emailStatus = data['is_email_verified'] == 'true';
      box.put(PrefKey.isEmailVerified, emailStatus);
    }
  }

  static Future<void> handleUpdateWalletJournal(
    Map<String, dynamic> data,
  ) async {
    if (data.containsKey('is_wallet_updated')) {
      // check if wallet controllers is loaded
      Utils.isControllerRegisteredThen<WalletController>(
        (ctrl) => ctrl.refreshAll(),
      );
    }
  }

  static Future<void> handleRoutes(
    Map<String, dynamic> data,
  ) async {
    if (!data.containsKey('route')) {
      return;
    }

    final routesData = NotificationRouteEntity.fromJson(data);
    final route = routesData.route;

    if (Get.currentRoute == route) {
      return;
    }

    if (route == '/notification') {
      final routesArg = routesData.arg;
      if (routesArg != null && routesArg.containsKey('adjust_event_id')) {
        // if arg adjust_event_id, adjust_event_revenue, adjust_event_currency
        AdjustGicConfig.logEvent(
          eventName: Utils.getValueFromMapKey<String>(
            routesArg,
            'adjust_event_id',
            defaultValue: '',
          ),
          revenue: Utils.getValueFromMapKey<double>(
            routesArg,
            'adjust_event_revenue',
            defaultValue: -1,
          ),
          currency: Utils.getValueFromMapKey<String>(
            routesArg,
            'adjust_event_currency',
            defaultValue: 'IDR',
          ),
        );
      }

      await Utils.delay();
      Utils.getBackToMain(thenToNotification: true);
      return;
    }

    if (route == '/wallet') {
      await Utils.delay();
      Utils.getBackToMain(thenToWallet: true);
      return;
    }

    if (route == '/profile') {
      await Utils.delay();
      Utils.getBackToMain(thenToProfile: true);
      return;
    }

    // klo sudah verify redirect ke home aja
    if (route == Routes.otpVerification) {
      if (Get.currentRoute == Routes.emailVerification) {
        Get.offAndToNamed(Routes.otpVerification);
        return;
      }
      if (UserInfoUtils().isOtpVerified) {
        Utils.getBackToMain(thenToHome: true);
        return;
      }
    }

    Get.toNamed(
      route ?? '/',
      arguments: routesData.arg,
    );
  }
}
