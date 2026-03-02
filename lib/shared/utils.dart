import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart' hide MultipartFile;
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/pages/main/presentation/controllers/main_controllers.dart';
import 'package:gic_mobile/pages/notification/presentation/controllers/notification_controller.dart';
import 'package:gic_mobile/pages/wallet/presentation/controllers/wallet_controller.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/services/language_service.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:mime/mime.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class Utils {
  Utils._();

  static Future<void> openUrl(
    String url, {
    LaunchMode mode = LaunchMode.externalApplication,
  }) async {
    try {
      final uri = Uri.parse(url);

      await launchUrl(
        uri,
        mode: mode,
      );
    } on Exception {
      throw 'Could not launch $url';
    }
  }

  /// Get file cache from URL and then share using [shareFilesWithResult]
  /// Image need to be loaded with [DefaultImageNetwork] first
  static Future<ShareResult> shareFileFromUrlCache(
    String imageUrl, {
    String? text,
    String? subject,
  }) async {
    final file = await DefaultCacheManager().getSingleFile(imageUrl);
    return Share.shareXFiles(
      [XFile(file.path)],
      text: text,
      subject: subject,
    );
  }

  /// only print if on debug mode
  static void dPrint(Object? object) {
    if (kDebugMode) print("Debug: $object");
  }

  /// get minutes format from seconds
  static String formatHHMMSS(int seconds) {
    // seconds = (seconds % 3600).truncate();
    final int minutes = (seconds / 60).truncate();

    final String minutesStr = (minutes).toString().padLeft(2, '0');
    final String secondsStr = (seconds % 60).toString().padLeft(2, '0');

    if (minutesStr == '0') {
      return "$minutesStr:$secondsStr";
    }

    return "$minutesStr:$secondsStr";
  }

  /// censor email
  static String censorEmail(String text) {
    // ignore: prefer_interpolation_to_compose_strings
    return text.substring(0, 4) +
        '****' +
        text.substring(text.length - 10, text.length);
  }

  /// check if controller is registered or lazyPut is already running
  static bool isControllerRegistered<T extends GetxController>() {
    return Get.isPrepared<T>() || Get.isRegistered<T>();
  }

  /// check if controller is registered or lazyPut is already running
  /// then run callback
  static void isControllerRegisteredThen<T extends GetxController>(
    Function(T ctrl) callback,
  ) {
    if (isControllerRegistered<T>()) {
      callback(Get.find<T>());
    }
  }

  /// Get back to main activity
  static void getBackToMain({
    bool thenToHome = false,
    bool thenToWallet = false,
    bool thenToNotification = false,
    bool thenToProfile = false,
  }) {
    Get.until(ModalRoute.withName(Routes.main));
    final mainCtrl = Get.find<MainController>();

    if (thenToHome) mainCtrl.goToHome();
    if (thenToWallet) {
      Utils.isControllerRegisteredThen<WalletController>(
          (ctrl) => ctrl.refreshAll());
      mainCtrl.goToWallet();
    }
    if (thenToNotification) {
      Utils.isControllerRegisteredThen<NotificationController>(
          (ctrl) => ctrl.resetController());
      mainCtrl.goToNotification();
    }
    if (thenToProfile) mainCtrl.goToProfile();
  }

  /// set state as logout
  static Future<void> setLogoutState() async {
    Get.find<LanguageService>().setToDefault();
    getBackToMain(thenToHome: true);

    final tokenService = Get.find<AuthTokenService>();
    await tokenService.clearToken();

    UserInfoUtils().clearLocalUserInfo();

    Utils.isControllerRegisteredThen<MainController>(
        (ctrl) => ctrl.resetController());
    Utils.isControllerRegisteredThen<HomeController>(
        (ctrl) => ctrl.resetController());
    Utils.isControllerRegisteredThen<WalletController>(
        (ctrl) => ctrl.resetController());
    Utils.isControllerRegisteredThen<NotificationController>(
        (ctrl) => ctrl.resetController());
  }

  /// set string as json dynamic
  static dynamic stringToJson(String? string) =>
      jsonDecode(string ?? '{}') as Map<String, dynamic>;

  /// Untuk FormData pas upload data.
  /// Cukup kasih file path.
  /// [isCompressed] cuman jalan jika file image
  /// klo gagal bakal kirim file yang uncompressed
  static Future<MultipartFile> multipartFileFromFilePath(
    String filePath, {
    bool isCompressed = true,
  }) async {
    final fileName = File(filePath).path.split('/').last;

    final isImage = lookupMimeType(filePath)?.split('/')[0] == 'image';

    if (isImage && isCompressed) {
      final compressedFile = await FlutterImageCompress.compressWithFile(
        filePath,
        quality: 80,
        minHeight: 720,
        minWidth: 1280,
      );

      if (compressedFile != null) {
        return MultipartFile.fromBytes(
          compressedFile.toList(),
          filename: fileName,
        );
      }
    }

    return MultipartFile.fromFile(
      filePath,
      filename: fileName,
    );
  }

  static Future<void> delay({int seconds = 1}) =>
      Future.delayed(Duration(seconds: seconds));

  static bool isVersionGreaterThan(String newVersion, String currentVersion) {
    List<String> currentV = currentVersion.split(".");
    List<String> newV = newVersion.split(".");
    bool result = false;
    for (var i = 0; i <= 2; i++) {
      result = int.parse(newV[i]) > int.parse(currentV[i]);
      if (int.parse(newV[i]) != int.parse(currentV[i])) break;
    }
    return result;
  }

  static T getValueFromMapKey<T>(
    Map<String, dynamic> map,
    String key, {
    required T defaultValue,
  }) {
    final value = map.entries.firstWhere((element) => element.key == key).value;
    if (value is T) {
      return value;
    }
    return defaultValue;
  }
}
