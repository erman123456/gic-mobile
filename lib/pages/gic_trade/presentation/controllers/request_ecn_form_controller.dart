import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_trade/data/gic_trade_repository.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/request_form_detail_entity.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/request_account/ecn_account/account_create_success_view.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class RequestEcnFormController extends GetxController {
  late int idParentType;
  late int idChildType;

  final formData = Rxn<RequestFormDetailEntity>();
  final selectedMetaTrade = Rxn<int>(1);
  final selectedCurrency = Rxn<int>(1);
  final selectedLeverage = Rxn<int>(1);
  final isTncChecked = false.obs;
  final isLoadingCreateAccount = false.obs;

  final IGicTradeRepository repo;

  RequestEcnFormController(this.repo);

  @override
  void onInit() {
    idParentType = GicTradeRoutes.getIdParentType();
    idChildType = GicTradeRoutes.getIdChildType();

    if (idParentType == -1) {
      Get.back();
      return;
    }

    getFormDetail();

    super.onInit();
  }

  Future<void> getFormDetail() async {
    final res = await repo.getRequestFormDetail(
      id: idParentType.toString(),
      idChild: idChildType.toString(),
    );

    res.fold(
      (l) => errorSnackbar(l),
      (r) => formData.value = r,
    );
  }

  Future<void> requestTradeAccount() async {
    isLoadingCreateAccount.value = true;
    final res = await repo.requestTradeAccount(
      parentAccountTypeId: idParentType,
      accountTypeId: idChildType,
      currencyOptionId: selectedCurrency.value ?? -1,
      leverageOptionId: selectedLeverage.value ?? -1,
      mt5OptionId: selectedMetaTrade.value ?? -1,
    );
    isLoadingCreateAccount.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        Get.until(ModalRoute.withName(GicTradeRoutes.main));
        Get.to(() => AccountCreateSuccess(accountNumber: r.value));
      },
    );
  }

  void onTapSignalTnc(String tncLink) {
    Get.to(
      () => TncPdfView(title: 'signal.tnc.section2'.tr, url: tncLink),
    );
  }

  void onTapOpeningAccountAgreement(String url) {
    Get.to(
      () => TncPdfView(
        title: 'gicTrade.openingAccountAgreement.title'.tr,
        url: url,
      ),
    );
  }
}
