import 'dart:io';

import 'package:integration_test/integration_test_driver.dart';

Future<void> main() async {
  const packageName = "com.gicindonesia.mobile.stg";
  const permissions = [
    'android.permission.ACCESS_COARSE_LOCATION',
  ];

  for (var element in permissions) {
    await Process.run('adb', ['shell', 'pm', 'grant', packageName, element]);
    // await Process.run('adb', ['shell', 'pm', 'revoke', packageName, element]);
  }

  await integrationDriver();
}
