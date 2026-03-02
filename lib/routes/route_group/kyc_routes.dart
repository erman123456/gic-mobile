import 'package:get/get.dart';
import 'package:gic_mobile/pages/kyc/bindings/kyc_binding.dart';
import 'package:gic_mobile/pages/kyc/bindings/kyc_preview_binding.dart';
import 'package:gic_mobile/pages/kyc/presentation/views/kyc_id_view.dart';
import 'package:gic_mobile/pages/kyc/presentation/views/kyc_preview_view.dart';
import 'package:gic_mobile/pages/kyc/presentation/views/kyc_being_verified_view.dart';

class KycRoutes {
  const KycRoutes._();

  static const main = "/kyc";
  static const beingVerified = "/being-verified";
  static const preview = "/preview";

  static Future<dynamic> goToMain() async {
    return await Get.toNamed(main);
  }

  static Future<dynamic> goToBeingVerified() async {
    return await Get.toNamed(main + beingVerified);
  }

  static Future<dynamic> goToPreview() async {
    return await Get.toNamed(main + preview);
  }

  static GetPage getPage() {
    return GetPage(
      name: main,
      page: () => const KycIdView(),
      binding: KycBinding(),
      children: [
        GetPage(
          name: beingVerified,
          page: () => const KycBeingVerfiedView(),
        ),
        GetPage(
          name: preview,
          page: () => const KycPreviewView(),
          binding: KycPreviewBinding(),
        ),
      ],
    );
  }
}
