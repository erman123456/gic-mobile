import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/adjust_config.dart';
import 'package:gic_mobile/config/firebase/firebase_config.dart';
import 'package:gic_mobile/config/lifecycle_event_handler.dart';
import 'package:gic_mobile/config/one_signal_config.dart';
import 'package:gic_mobile/config/uni_links_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/splash/data/splash_repository.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/services/language_service.dart';
import 'package:jiffy/jiffy.dart';
import 'package:safe_device/safe_device.dart';

class SplashController extends GetxController {
  final lifecycleEventHandler = LifecycleEventHandler();

  final ISplashRepository repo;

  SplashController(this.repo);

  @override
  void onInit() {
    _initCheck();

    if (Platform.isAndroid) {
      setOptimalDisplayMode();
    }

    super.onInit();
  }

  Future<void> _initCheck() async {
    final startTime = DateTime.now().millisecondsSinceEpoch;

    final isNotSafe =
        await SafeDevice.isJailBroken || !(await SafeDevice.isRealDevice);
    if (kReleaseMode && isNotSafe) {
      await _showRootedDialog();
      return;
    }

    await Future.wait([
      FirebaseConfig.init(),
      OneSignalConfig.init(),
      AdjustGicConfig.init(),
      // AppsFlyerConfig.init();
      UniLinkHandler.init(),
    ]);

    WidgetsBinding.instance.addObserver(lifecycleEventHandler);

    if (AuthTokenService.to.isAuthenticated.isFalse) {
      LanguageService.to.setToDefault();
    }

    final langId = Get.find<LanguageService>().currLang.value;
    Jiffy.locale(langId);

    final authToken = Get.find<AuthTokenService>();
    final String route =
        authToken.isAuthenticated.isTrue ? Routes.main : Routes.onboard;

    final timeDiff = DateTime.now().millisecondsSinceEpoch - startTime;
    // delay minimum 1 detik
    if (timeDiff < 1000) {
      await Future.delayed(Duration(milliseconds: 1000 - timeDiff));
    }

    /// list route
    // final mainRoutes = AppPages.routes.map((element) => {
    //       'name': element.name,
    //       'path.keys': element.path.keys,
    //       'children': element.children.map((e) => {
    //             'name': e.name,
    //             'path.keys': e.path.keys,
    //             'children': e.children.map((e1) => {
    //                   'name': e1.name,
    //                   'path.keys': e1.path.keys,
    //                 }),
    //           }),
    //     });

    // if current route not splash, a high chance user already open another page
    if (Get.currentRoute == Routes.splash) {
      Get.offAllNamed(route);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(lifecycleEventHandler);
    super.dispose();
  }

  /// Show dialog if device is rooted
  Future<void> _showRootedDialog() {
    return Get.defaultDialog(
      title: 'error.deviceRooted.title'.tr,
      content: Text('error.deviceRooted.body'.tr),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      radius: Dimens.borderRadius,
      barrierDismissible: false,
      onWillPop: () async => false,
      confirm: TextButton(
        onPressed: () => exit(0),
        child: Text('Close App'.tr),
      ),
    );
  }

  // https://stackoverflow.com/a/66839226/4917020
  Future<void> setOptimalDisplayMode() async {
    final List<DisplayMode> supported = await FlutterDisplayMode.supported;
    final DisplayMode active = await FlutterDisplayMode.active;

    final List<DisplayMode> sameResolution = supported
        .where((DisplayMode m) =>
            m.width == active.width && m.height == active.height)
        .toList()
      ..sort((DisplayMode a, DisplayMode b) =>
          b.refreshRate.compareTo(a.refreshRate));

    final DisplayMode mostOptimalMode =
        sameResolution.isNotEmpty ? sameResolution.first : active;

    /// This setting is per session.
    /// Please ensure this was placed with `initState` of your root widget.
    await FlutterDisplayMode.setPreferredMode(mostOptimalMode);
  }
}
