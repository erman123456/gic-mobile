import 'dart:io';

import 'package:adjust_sdk/adjust.dart';
import 'package:adjust_sdk/adjust_config.dart';
import 'package:adjust_sdk/adjust_event.dart';
import 'package:flutter/foundation.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AdjustGicConfig {
  static Future<void> init() async {
    final config = AdjustConfig(
      '1knnq3v38h8g',
      kDebugMode ? AdjustEnvironment.sandbox : AdjustEnvironment.production,
    );

    config.logLevel = kDebugMode ? AdjustLogLevel.error : AdjustLogLevel.error;
    config.preinstallTrackingEnabled = true;

    if (Platform.isIOS) {
      final trackingStatus = await Adjust.getAppTrackingAuthorizationStatus();

      // Status
      // 0: ATTrackingManagerAuthorizationStatusNotDetermined
      // 1: ATTrackingManagerAuthorizationStatusRestricted
      // 2: ATTrackingManagerAuthorizationStatusDenied
      // 3: ATTrackingManagerAuthorizationStatusAuthorized

      // if not asked yet
      if (trackingStatus == 0) {
        await Adjust.requestTrackingAuthorizationWithCompletionHandler();
      }
    }

    Adjust.start(config);

    final box = Hive.box('gic');

    final adjustAdId = await Adjust.getAdid();
    box.put(PrefKey.adjustAdId, adjustAdId);
    Utils.dPrint("Adjust - AdId: $adjustAdId");

    if (Platform.isIOS) {
      final adjustIdfa = await Adjust.getIdfa();
      box.put(PrefKey.adjustIdfa, adjustIdfa);
      Utils.dPrint("Adjust - Idfa: $adjustIdfa");
    }

    if (Platform.isAndroid) {
      final googleAdId = await Adjust.getGoogleAdId();
      box.put(PrefKey.adjustGoogleAdId, googleAdId);
      Utils.dPrint("Adjust - Google AdId: $googleAdId");
    }
  }

  static final Map<String, String> eventMapping = {
    'adj_deposit_idr_duitku': '5u5s6o',
    'adj_deposit_idr_manual': '7hv4wy',
    'adj_first_register': 'xv4o10',
    'adj_kyc_submit': 'nhsuyz',
    'adj_login': 'pdcs78',
    'adj_otp': 'vc6qzx',
  };

  static void logEvent({
    required String eventName,
    num? revenue,
    String? currency,
    Map<String, String>? callbackParameter,
    Map<String, String>? partnerParameters,
  }) {
    final eventToken = eventMapping.entries
        .firstWhere((element) => element.key == eventName)
        .value;

    final event = AdjustEvent(eventToken);

    if (revenue != null && currency != null) {
      event.setRevenue(revenue, currency);
    }

    callbackParameter?.forEach(
      (key, value) => event.addCallbackParameter(key, value),
    );

    partnerParameters?.forEach(
      (key, value) => event.addPartnerParameter(key, value),
    );

    Adjust.trackEvent(event);

    Utils.dPrint("Adjust Event: $eventName");
  }
}
