import 'dart:io';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/remote_config_key.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:validators/sanitizers.dart';

class RealtimeDatabaseHandler {
  static void setup() {
    final database = FirebaseDatabase.instance;

    // Maintenance
    database.ref(RealtimeDatabasePath.isMaintenance).onValue.listen((event) {
      final rawData = event.snapshot.value.toString().toLowerCase();
      final isMaintenance = rawData.isBool ? toBoolean(rawData) : false;

      if (isMaintenance && Get.currentRoute != Routes.maintenance) {
        // nunggu onboarding
        // await Utils.delay(seconds: 2);
        Get.offAllNamed(Routes.maintenance);
        return;
      }

      if (!isMaintenance && Get.currentRoute == Routes.maintenance) {
        Get.offAllNamed(Routes.main);
        return;
      }
    });

    // App Version Check
    String databasePath = RealtimeDatabasePath.versionAndroid;
    if (Platform.isIOS) {
      databasePath = RealtimeDatabasePath.versionIos;
    }

    database.ref(databasePath).onValue.listen((event) async {
      // nunggu sampai homepage
      while (Get.currentRoute != '/') {
        await Utils.delay();
      }

      final newVersion = event.snapshot.value.toString().toLowerCase();

      final packageInfo = await PackageInfo.fromPlatform();
      String currentVersion = packageInfo.version;

      if (Utils.isVersionGreaterThan(newVersion, currentVersion)) {
        final dialogTitleWidget = Text('updateVersion.title'.tr);
        final dialogTextWidget = Text('updateVersion.subTitle'.tr);

        String storeLink =
            'https://play.google.com/store/apps/details?id=com.gicindonesia.mobile';
        if (Platform.isIOS) {
          storeLink = 'https://apps.apple.com/id/app/gictrade/id1590171366';
        }
        updateAction() => Utils.openUrl(
              storeLink,
              mode: LaunchMode.externalApplication,
            );

        final updateButtonTextWidget = Text('btnUpdate'.tr);

        List<Widget> actions = [
          Platform.isAndroid
              ? TextButton(
                  onPressed: updateAction,
                  child: updateButtonTextWidget,
                )
              : CupertinoDialogAction(
                  onPressed: updateAction,
                  child: updateButtonTextWidget,
                ),
        ];

        final dialog = Platform.isAndroid
            ? AlertDialog(
                title: dialogTitleWidget,
                content: dialogTextWidget,
                actions: actions,
              )
            : CupertinoAlertDialog(
                title: dialogTitleWidget,
                content: dialogTextWidget,
                actions: actions,
              );

        Get.dialog(
          WillPopScope(onWillPop: () async => false, child: dialog),
          barrierDismissible: false,
          useSafeArea: true,
        );
      }
    });
  }
}
