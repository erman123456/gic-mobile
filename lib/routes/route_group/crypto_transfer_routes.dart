import 'package:get/get.dart';
import 'package:gic_mobile/pages/crypto_transfer/bindings/crypto_transfer_binding.dart';
import 'package:gic_mobile/pages/crypto_transfer/presentation/views/crypto_transfer_view.dart';
import 'package:gic_mobile/routes/middleware/auth_middleware.dart';

class CryptoTransferRoutes {
  const CryptoTransferRoutes._();

  static const argSetPage = 'argSetPage';
  static const argIso = 'argIso';

  static const withdrawPage = 'withdraw';
  static const depositPage = 'deposit';

  static String? getSetPage() => Get.arguments?[argSetPage];

  static String? getIso() => Get.arguments?[argIso];

  static const main = "/crypto-transfer";

  static Future<dynamic> goToMain() async {
    return await Get.toNamed(main);
  }

  static Future<dynamic> goToDeposit({required String iso}) async {
    return await Get.toNamed(
      main,
      arguments: {
        argSetPage: depositPage,
        argIso: iso,
      },
    );
  }

  static Future<dynamic> goToWithdraw({required String iso}) async {
    return await Get.toNamed(
      main,
      arguments: {
        argSetPage: withdrawPage,
        argIso: iso,
      },
    );
  }

  static GetPage getPage() {
    return GetPage(
      name: main,
      page: () => const CryptoTransferView(),
      binding: CryptoTransferBinding(),
      middlewares: [EnsureAuthMiddleware()],
    );
  }
}
