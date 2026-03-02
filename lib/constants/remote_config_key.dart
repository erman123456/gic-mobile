import 'package:flutter/foundation.dart';

class RealtimeDatabasePath {
  RealtimeDatabasePath._();

  static const _root = kReleaseMode ? '/live' : '/staging';

  static const isMaintenance = '$_root/config/is_maintenance';

  static const versionAndroid = '$_root/app_version/android';
  static const versionIos = '$_root/app_version/ios';
}
