import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/app_configs.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/shared/crypto_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:uni_links/uni_links.dart';

class UniLinkHandler {
  static Future<void> init() async {
    try {
      getInitialLink().then((link) => handleUri(link));

      linkStream.listen((link) => handleUri(link));
    } on PlatformException {
      // Handle exception by warning the user their action did not succeed
      // return?
    }
  }

  static Future<void> handleUri(String? link) async {
    if (link == null) {
      // don't do anything if null
      return;
    }

    final trimmedUrl = trimUrl(link);
    // final rawUri = Uri.parse(trimmedUrl);

    while (!Get.isRegistered<HomeController>()) {
      // wait splash screen
      await Future.delayed(const Duration(seconds: 1));
    }

    // if (AuthTokenService.to.isAuthenticated.isFalse) {
    //   Get.toNamed(Routes.login);
    //   return;
    // }

    Uri? uri;
    try {
      final decrypted = CryptoUtils(key: AppConfigs.uniLinksPrivateKey32)
          .decryptFromBase64(encryptedBase64: trimmedUrl.toString());
      uri = Uri.parse(decrypted);
    } on FormatException catch (e) {
      Utils.dPrint('Error parsing UniLink: ${e.toString()}');
      return;
    }

    final segments = uri.pathSegments;
    if (segments[0] == 'main') {
      switch (segments[1]) {
        case 'home':
          Utils.getBackToMain(thenToHome: true);
          break;
        case 'wallet':
          Utils.getBackToMain(thenToWallet: true);
          break;
        case 'notification':
          Utils.getBackToMain(thenToNotification: true);
          break;
        case 'profile':
          Utils.getBackToMain(thenToProfile: true);
          break;
      }
      return;
    }

    final queryParams = uri.queryParameters;
    Get.toNamed(uri.path, arguments: queryParams);
  }

  static String trimUrl(String fullUrl) => fullUrl.trim().replaceAll(
        'https://www.gicindonesia.com/gic-trade/open/',
        '',
      );
}
