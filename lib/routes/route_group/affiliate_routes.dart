import 'package:get/get.dart';
import 'package:gic_mobile/pages/affiliate/bindings/affiliate_binding.dart';
import 'package:gic_mobile/pages/affiliate/bindings/affiliate_detail_binding.dart';
import 'package:gic_mobile/pages/affiliate/bindings/affiliate_detail_history_binding.dart';
import 'package:gic_mobile/pages/affiliate/bindings/register_ib_binding.dart';
import 'package:gic_mobile/pages/affiliate/presentation/view/affiliate_detail_view.dart';
import 'package:gic_mobile/pages/affiliate/presentation/view/affiliate_downline_history_view.dart';
import 'package:gic_mobile/pages/affiliate/presentation/view/affiliate_view.dart';
import 'package:gic_mobile/pages/affiliate/presentation/view/component/register_ib_view.dart';

class AffiliateRoutes {
  const AffiliateRoutes._();

  static const main = "/affiliate";

  static const detail = "/detail";
  static const detailHistory = "/detailHistory";
  static const bonusDetailView = "/bonusDetailView";
  static const bonusDetailTraderCashback = "/bonusDetailTraderCashback";

  static const registerIb = "/registerIb";

  static const argLevel = 'level';
  static const argEmail = 'email';
  static const argBonus = 'bonus';

  static String? getArgLevel() => Get.arguments?[argLevel];

  static String? getArgEmail() => Get.arguments?[argEmail];

  static String? getArgBonus() => Get.arguments?[argBonus];

  static Future<dynamic> goToMain() async {
    return await Get.toNamed(main);
  }

  static Future<dynamic> goToDetailHistory({
    required String level,
    required String email,
    required String bonus,
  }) async {
    return await Get.toNamed(
      main + detail + detailHistory,
      arguments: {
        argLevel: level,
        argEmail: email,
        argBonus: bonus,
      },
    );
  }

  static Future<dynamic> goToRegisterIb() async {
    return await Get.toNamed(main + registerIb);
  }

  static GetPage getPage() {
    return GetPage(
      name: main,
      page: () => const AffiliateView(),
      binding: AffiliateBinding(),
      children: [
        GetPage(
          name: detail,
          page: () => const AffiliateDetailView(),
          binding: AffiliateDetailBinding(),
          children: [
            GetPage(
              name: detailHistory,
              page: () => const AffiliateDownlineHistoryView(),
              binding: AffiliateDownlineHistoryBinding(),
            ),
          ],
        ),
        GetPage(
          name: registerIb,
          page: () => const RegisterIbView(),
          binding: RegisterIbBinding(),
        ),
      ],
    );
  }
}
