import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/affiliate/data/affiliate_repository.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/trade_account_entity.dart';
import 'package:gic_mobile/pages/affiliate/presentation/controllers/component_rank_controller.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/trader_account_select.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class RegisterIbController extends GetxController {
  final userInfo = UserInfoUtils();

  final formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final urlSosmedCtrl = TextEditingController();
  final promoCodeCtrl = TextEditingController();

  final listTraderAccount = RxList<TradeAccountEntity>();
  final selectedTraderAccount = Rxn<TradeAccountEntity>();

  final listOptionGetCustomer = RxList<ItemEntity>();
  final optionGetCustomer = Rxn<int>();

  final listOptionCustomerCount = RxList<ItemEntity>();
  final optionCustomerCount = Rxn<int>();

  final isLoadingSubmit = false.obs;
  final canSubmit = false.obs;

  final tnc = Rxn<String>();

  final IAffiliateRepository repo;

  RegisterIbController(this.repo);

  @override
  void onInit() {
    nameCtrl.text = userInfo.fullName ?? '';
    emailCtrl.text = userInfo.email ?? '';
    phoneCtrl.text = userInfo.phone ?? '';

    getTradeAccount();
    getCustomerOption();
    getTnc();

    super.onInit();
  }

  Future<void> getTnc() async {
    final res = await repo.getPublicFile();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => tnc.value = r.tncIbRegistration,
    );
  }

  Future<void> getTradeAccount() async {
    final res = await repo.getTradeAccountRegisterIb();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => listTraderAccount.value = r,
    );
  }

  Future<void> getCustomerOption() async {
    // enggak pake await biar langsung jalan 2
    repo.getCustomerTypeRegisterIb().then(
          (res) => res.fold(
            (l) => errorSnackbar(l),
            (r) => listOptionGetCustomer.value = r,
          ),
        );

    repo.getCustomerEstimateRegisterIb().then(
          (res) => res.fold(
            (l) => errorSnackbar(l),
            (r) => listOptionCustomerCount.value = r,
          ),
        );
  }

  Future<void> onTapSelectAccountTrade() async {
    await Get.to(
      () => TraderAccountSelectView(
        traderAccountList: listTraderAccount,
        traderAccountSelected: selectedTraderAccount.value,
        onSelected: (res) =>
            selectedTraderAccount.value = res as TradeAccountEntity,
      ),
    );
  }

  Future<void> onTapShowTerms() async {
    Get.to(
      () => TncPdfView(
        title: 'IB Registration',
        url: tnc.value ?? '',
      ),
    );
  }

  void validateForm() {
    canSubmit.value = selectedTraderAccount.value != null &&
        optionGetCustomer.value != null &&
        optionCustomerCount.value != null &&
        (formKey.currentState?.validate() ?? false);
  }

  Future<void> onRegisterIb() async {
    AnalyticsHandler.logEvent(name: 'trc_gic_affiliate_daftar_ib');

    isLoadingSubmit.value = true;
    final res = await repo.registerIb(
      accountNumber:
          selectedTraderAccount.value?.accountNumber.toString() ?? '',
      howGetCustomer: optionGetCustomer.value ?? -1,
      estimateCustomerBring: optionCustomerCount.value ?? -1,
      urlSocialMedia: urlSosmedCtrl.text,
      promoCode: promoCodeCtrl.text,
    );
    isLoadingSubmit.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => Utils.isControllerRegisteredThen<ComponentRankController>(
        (ctrl) {
          ctrl.getRank();
          Get.back();
        },
      ),
    );
  }
}
