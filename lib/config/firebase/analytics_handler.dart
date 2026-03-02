import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:gic_mobile/shared/utils.dart';

class AnalyticsHandler {
  static Future<void> logEvent({
    required String name,
    Map<String, Object?>? parameters,
    AnalyticsCallOptions? callOptions,
  }) async {
    Utils.dPrint("AnalyticsHandler. Name: $name");

    if (kReleaseMode) {
      // if (true) {
      FirebaseAnalytics.instance.logEvent(
        name: name,
        parameters: parameters,
        callOptions: callOptions,
      );
    }
  }
}
