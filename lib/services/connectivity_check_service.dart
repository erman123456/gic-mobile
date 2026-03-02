import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/routes/app_pages.dart';

class ConnectivityCheckService extends GetxService {
  StreamSubscription<ConnectivityResult>? _connServiceListener;

  @override
  void onInit() async {
    // handle first check
    if (await isNoConnection()) {
      Get.toNamed(Routes.noConnection);
    }

    _connServiceListener = Connectivity().onConnectivityChanged.listen(
      (status) {
        // if (Platform.isIOS && kDebugMode) {
        //   return;
        // }

        if (status == ConnectivityResult.none) {
          Get.toNamed(Routes.noConnection);
        }
      },
    );

    super.onInit();
  }

  @override
  void onClose() {
    _connServiceListener?.cancel();

    super.onClose();
  }

  static Future<bool> isNoConnection() async =>
      await Connectivity().checkConnectivity() == ConnectivityResult.none;
}
