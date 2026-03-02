import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppConfigs {
  AppConfigs._();

  //General
  static const String defaultDateFormat = 'dd/MM/y';
  static const int maxRepeatRequest = 1;

  static const String portalBaseUrl = kReleaseMode
      ? 'https://api.gicindonesia.com/api/v1'
      : 'https://staging.indoapigic.com/api/v1';
      // : 'https://api.testing.gicindonesia.com/api/v1';

  static const String portalBaseUrlV2 = kReleaseMode
      ? 'https://api.gicindonesia.com/api/v2'
      : 'https://staging.indoapigic.com/api/v2';

  static const Color shimmerBaseColor = Color(0xFFE0E0E0);
  static const Color shimmerHighlightColor = Color(0xFFF5F5F5);

  static const int passwordLength = 8;

  /// karena ini enggak butuh terlalu secure, diletak disini aja
  static const String uniLinksPrivateKey32 = 'GIC!Uni-Links&private*key-456345';
}
