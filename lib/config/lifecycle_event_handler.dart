import 'package:adjust_sdk/adjust.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LifecycleEventHandler extends WidgetsBindingObserver {
  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
    switch (state) {
      case AppLifecycleState.resumed:
        final userInfo = UserInfoUtils();
        // on app resume from background
        Adjust.onResume();

        if (!userInfo.isEmailVerified) {
          userInfo.updateLocalUserInfo();
        }
        PinHandler().onAppResumed();
        break;
      case AppLifecycleState.inactive:
        PinHandler().onAppInactive();
        break;
      case AppLifecycleState.paused:
        Adjust.onPause();
        PinHandler().onAppPaused();
        break;
      case AppLifecycleState.detached:
        // on app minimized
        // PinHandler().onAppInactive();
        break;
    }
  }
}

class PinHandler {
  final box = Hive.box('gic');
  final _userInfo = UserInfoUtils();

  bool get isPinUnlocked => box.get(PrefKey.isPinUnlocked) ?? false;

  set isPinUnlocked(bool value) => box.put(PrefKey.isPinUnlocked, value);

  Future<void> onAppPaused() async {
    if (_userInfo.isPinActive) {
      box.put(PrefKey.appLastStateId, AppLifecycleState.paused.index);
    }
  }

  Future<void> onAppInactive() async {
    if (_userInfo.isPinActive) {
      final prevState = box.get(PrefKey.appLastStateId);
      final prevStateIsNotPaused = prevState != null &&
          AppLifecycleState.values[prevState] != AppLifecycleState.paused;

      final nowTimestamp = DateTime.now().millisecondsSinceEpoch;

      if (prevState == null || prevStateIsNotPaused) {
        box.put(PrefKey.appBgTime, nowTimestamp);
      }

      box.put(PrefKey.appLastStateId, AppLifecycleState.inactive.index);
    }
  }

  Future<void> onAppResumed() async {
    if (_userInfo.isPinActive) {
      const pinLockSeconds = 1 * 60; // delay 1 menit
      // const pinLockSeconds = .1;
      final appBgTime = box.get(PrefKey.appBgTime) ?? 0;
      final allowedBackgroundTime = appBgTime + (pinLockSeconds * 1000);

      final nowTimestamp = DateTime.now().millisecondsSinceEpoch;
      final isTimeout = nowTimestamp > allowedBackgroundTime;

      if (isTimeout) {
        isPinUnlocked = false;
      }

      if (!isPinUnlocked) {
        // nunggu context
        Future.delayed(
          const Duration(milliseconds: 500),
          () => Get.toNamed(Routes.pin),
        );
      }

      box.delete(PrefKey.appBgTime);
      box.put(PrefKey.appLastStateId, AppLifecycleState.resumed.index);
    }
  }
}
