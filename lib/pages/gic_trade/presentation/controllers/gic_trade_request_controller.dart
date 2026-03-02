import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/request_form_detail_entity.dart';
import 'package:gic_mobile/pages/gic_trade/data/gic_trade_repository.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/request_type_list_entity.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/gic_trade_controller.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/new/form_request_view.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/new/request_type_child_view.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class GicTradeRequestController extends GetxController {
  final _userInfo = UserInfoUtils();

  final tradingRules = Rxn<String>();
  final mmRules = Rxn<String>();
  final isMmTncChecked = false.obs;
  final isLoadingMmRequest = false.obs;

  final accTypes = RxList<RequestTypeListEntity>();
  final currAccType = Rxn<int>();
  final currAccKey = Rxn<String>();

  final childAccTypes = RxList<RequestTypeListEntity>();
  final currChildAccType = Rxn<int>();

  final formData = Rxn<RequestFormDetailEntity>();
  final selectedMetaTrade = Rxn<int>(1);
  final selectedCurrency = Rxn<int>(1);
  final selectedLeverage = Rxn<int>(1);
  final isTncChecked = false.obs;
  final isLoadingCreateAccount = false.obs;

  final IGicTradeRepository repo;

  GicTradeRequestController(this.repo);

  @override
  void onInit() {
    getAccType();
    getPublicFile();

    super.onInit();
  }

  Future<void> getAccType() async {
    final res = await repo.getRequestType();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => accTypes.value = r,
    );
  }

  Future<void> getChildAccType() async {
    final res = await repo.getRequestTypeChild(id: currAccType.toString());

    res.fold(
      (l) => errorSnackbar(l),
      (r) => childAccTypes.value = r,
    );
  }

  Future<void> getFormDetail() async {
    final res = await repo.getRequestFormDetail(
      id: currAccType.toString(),
      idChild: currChildAccType.toString(),
    );

    res.fold(
      (l) => errorSnackbar(l),
      (r) => formData.value = r,
    );
  }

  void onSelectAccountType() {
    final pageTitle =
        accTypes.firstWhere((element) => element.id == currAccType.value).name;

    if (currAccKey.value == 'forex_trading.account.live_trading') {
      if (_userInfo.kycStatus != 2) {
        return errorSnackbar('gicTrade.kycNotVerified'.tr);
      }
      getChildAccType();
      Get.to(() => const RequestTypeChildView());
      return;
    }

    if (currAccKey.value == 'forex_trading.account.live_market_maker') {
      if (_userInfo.kycStatus != 2) {
        return errorSnackbar('gicTrade.kycNotVerified'.tr);
      }
      GicTradeRoutes.goToRequestMarketMakerAccount(pageTitle);

      return;
    }

    if (currAccKey.value == 'forex_trading.account.demo_trading') {
      requestDemoAccount();
      return;
    }
  }

  void onSelectChildAccountType() {
    final selectedChild = childAccTypes
        .firstWhere((element) => element.id == currChildAccType.value);

    if (selectedChild.key == 'forex_trading.account.ecn_account') {
      if (_userInfo.kycStatus != 2) {
        return errorSnackbar('gicTrade.kycNotVerified'.tr);
      }
      GicTradeRoutes.goToRequestEcn(
        idParent: currAccType.value ?? -1,
        idChild: selectedChild.id,
      );
      return;
    }

    getFormDetail();
    Get.to(() => FormRequestView(title: selectedChild.name));
  }

  Future<void> requestTradeAccount() async {
    AnalyticsHandler.logEvent(name: 'trc_gic_trade_add_account');

    isLoadingCreateAccount.value = true;
    final res = await repo.requestTradeAccount(
      parentAccountTypeId: currAccType.value ?? -1,
      accountTypeId: currChildAccType.value ?? -1,
      currencyOptionId: selectedCurrency.value ?? -1,
      leverageOptionId: selectedLeverage.value ?? -1,
      mt5OptionId: selectedMetaTrade.value ?? -1,
    );
    isLoadingCreateAccount.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        final accountName = childAccTypes
            .firstWhere((element) => element.id == currChildAccType.value)
            .name;

        // Get.toNamed(
        //   Routes.gicTrade + Routes.requestAccountVerification,
        //   arguments: 'Request ' + accountName,
        // );

        // GicTradeRoutes.goToRequestAccountVerification('Request $accountName');
        Get.to(
          () => TaskSuccessView(
            appBarTitle: 'Request $accountName',
            iconPath: Assets.panaIllustStartupLife,
            isPngImage: true,
            text1: '$accountName ${'label.succeed'.tr}',
            text2: 'requestAccount.verification.subTitle'.tr,
            textButton: 'btnBackToGicTrade'.tr,
            onTapButton: () {
              Utils.isControllerRegisteredThen<GicTradeController>(
                (ctrl) => ctrl.getAccountsVoid(),
              );
              Get.close(4);
            },
          ),
        );
      },
    );
  }

  Future<void> requestMarketMakerAccount() async {
    AnalyticsHandler.logEvent(name: 'trc_gic_trade_add_account');

    final accountName = accTypes
        .firstWhere(
          (element) => element.id == currAccType.value,
        )
        .name;

    isLoadingMmRequest.value = true;
    final res = await repo.requestLiveAccount(accountType: 2);
    isLoadingMmRequest.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        // return GicTradeRoutes.goToRequestAccountVerification('Request $accountName');
        Get.to(
          () => TaskSuccessView(
            appBarTitle: 'Request $accountName',
            iconPath: Assets.panaIllustStartupLife,
            isPngImage: true,
            text1: '$accountName ${'label.succeed'.tr}',
            text2: 'requestAccount.verification.subTitle'.tr,
            textButton: 'btnBackToGicTrade'.tr,
            onTapButton: () {
              Utils.isControllerRegisteredThen<GicTradeController>(
                (ctrl) => ctrl.getAccountsVoid(),
              );
              Get.close(3);
            },
          ),
        );
      },
    );
  }

  Future<void> requestDemoAccount() async {
    AnalyticsHandler.logEvent(name: 'trc_gic_trade_add_account');

    final res = await repo.requestDemoAccount();

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        Get.to(
          () => TaskSuccessView(
            appBarTitle: 'Request ${'requestPromoAccount.title'.tr}',
            iconPath: Assets.panaIllustStartupLife,
            isPngImage: true,
            text1: '${'requestPromoAccount.title'.tr} ${'label.succeed'.tr}',
            text2: 'requestAccount.verification.subTitle'.tr,
            textButton: 'btnBackToGicTrade'.tr,
            onTapButton: () {
              Utils.isControllerRegisteredThen<GicTradeController>(
                (ctrl) => ctrl.getAccountsVoid(),
              );
              Get.close(2);
            },
          ),
        );

        // return GicTradeRoutes.goToRequestAccountVerification(
        //     'Request ${'requestPromoAccount.title'.tr}');
      },
    );
  }

  Future<void> getPublicFile() async {
    final res = await repo.getPublicFile();
    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        tradingRules.value = r.tradingRules;
        mmRules.value = r.mmRules;
      },
    );
  }

  void onTapTermShow({
    required String title,
    required String filePath,
  }) {
    Get.to(
      () => TncPdfView(
        title: title,
        url: filePath,
      ),
    );
  }
}
