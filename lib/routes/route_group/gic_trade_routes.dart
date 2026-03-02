import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/gic_trade/bindings/ecn_feature_binding.dart';
import 'package:gic_mobile/pages/gic_trade/bindings/ecn_form_binding.dart';
import 'package:gic_mobile/pages/gic_trade/bindings/ecn_fund_transfer_binding.dart';
import 'package:gic_mobile/pages/gic_trade/bindings/ecn_spread_list_binding.dart';
import 'package:gic_mobile/pages/gic_trade/bindings/gic_trade_binding.dart';
import 'package:gic_mobile/pages/gic_trade/bindings/gic_trade_request_binding.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/add_account_gic_trade.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/detail/gic_trade_detail.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/gic_trade_view.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/new/request_market_maker_view.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/new/request_type_view.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/request_account/ecn_account/ecn_feature_view.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/request_account/ecn_account/ecn_form_request_view.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/request_account/ecn_account/ecn_fund_transfer_view.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/request_account/ecn_account/spread_list_view.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/request_account/request_promo_account.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/request_account/request_trading_account.dart';

class GicTradeRoutes {
  const GicTradeRoutes._();

  static String argAccNumber = 'argAccNumber';
  static String argIdParentType = 'argIdParentType';
  static String argIdChildType = 'argIdChildType';

  static String getAccNumber() => Get.arguments?[argAccNumber] ?? '';

  static int getIdParentType() => Get.arguments?[argIdParentType] ?? '';

  static int getIdChildType() => Get.arguments?[argIdChildType] ?? '';

  static const main = "/gicTrade";
  static const gicTradeDetail = "/gicTradeDetail";
  static const gicTradeRequest = "/request";
  static const addAccountGicTrade = "/addAccountGicTrade";

  @Deprecated('kayak-nya enggak di pake lagi')
  static const requestTradingAccount = "/requestTradingAccount";

  static const requestMarketMakerAccount = "/requestMarketMakerAccount";
  static const requestPromoAccount = "/requestPromoAccount";

  static const requestEcn = "/requestEcn";
  static const ecnSpreadList = "/ecnSpreadList";
  static const ecnForm = "/ecnForm";
  static const ecnFundTransfer = "/ecnFundTransfer";

  static Future<dynamic> goToMain() async {
    return await Get.toNamed(main);
  }

  static Future<dynamic> goToAddAccount() async {
    return await Get.toNamed(main + addAccountGicTrade);
  }

  static Future<dynamic> goToRequestMarketMakerAccount(
      dynamic arguments) async {
    return await Get.toNamed(main + requestMarketMakerAccount,
        arguments: arguments);
  }

  static Future<dynamic> goToRequestPromoAccount(dynamic arguments) async {
    return await Get.toNamed(main + requestPromoAccount, arguments: arguments);
  }

  static Future<dynamic> goToRequest() async {
    return await Get.toNamed(main + gicTradeRequest);
  }

  static Future<dynamic> goToDetail() async {
    AnalyticsHandler.logEvent(name: 'trc_gic_trade_view_account');

    return await Get.toNamed(main + gicTradeDetail);
  }

  static Future<dynamic> goToRequestEcn({
    required int idParent,
    required int idChild,
  }) async {
    return await Get.toNamed(main + requestEcn, arguments: {
      argIdParentType: idParent,
      argIdChildType: idChild,
    });
  }

  static Future<dynamic> goToEcnSpreadList({
    required int idParentType,
    required int idChildType,
  }) async {
    return await Get.toNamed(main + requestEcn + ecnSpreadList, arguments: {
      argIdParentType: idParentType,
      argIdChildType: idChildType,
    });
  }

  static Future<dynamic> goToEcnRequestForm({
    required int idParentType,
    required int idChildType,
  }) async {
    return await Get.toNamed(main + requestEcn + ecnForm, arguments: {
      argIdParentType: idParentType,
      argIdChildType: idChildType,
    });
  }

  static Future<dynamic> goToEcnFundTransfer(
      {required String accNumber}) async {
    return await Get.toNamed(main + requestEcn + ecnFundTransfer, arguments: {
      argAccNumber: accNumber,
    });
  }

  static GetPage getPage() {
    return GetPage(
      name: main,
      page: () => const GicTradeView(),
      binding: GicTradeBinding(),
      children: [
        GetPage(
          name: gicTradeDetail,
          page: () => const GicTradeDetail(),
        ),
        GetPage(
          name: gicTradeRequest,
          page: () => const RequestTypeView(),
          binding: GicTradeRequestBinding(),
        ),
        GetPage(
          name: addAccountGicTrade,
          page: () => const AddAccountGicTrade(),
          binding: GicTradeRequestBinding(),
        ),
        GetPage(
          name: requestTradingAccount,
          page: () => const RequestTradingAccount(),
        ),
        GetPage(
          name: requestMarketMakerAccount,
          page: () => const RequestMarketMakerView(),
        ),
        GetPage(
          name: requestPromoAccount,
          page: () => const RequestPromoAccount(),
        ),
        GetPage(
          name: requestEcn,
          page: () => const EcnFeatureView(),
          binding: EcnFeatureBinding(),
          children: [
            GetPage(
              name: ecnSpreadList,
              page: () => const SpreadListView(),
              binding: EcnSpreadListBinding(),
            ),
            GetPage(
              name: ecnForm,
              page: () => const EcnFormRequestView(),
              binding: EcnFormBinding(),
            ),
            GetPage(
              name: ecnFundTransfer,
              page: () => const EcnFundTransferView(),
              binding: EcnFundTransferBinding(),
            ),
          ],
        ),
      ],
    );
  }
}
