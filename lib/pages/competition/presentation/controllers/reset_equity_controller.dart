import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/competition/data/competition_repository.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_participant_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_reset_info_entity.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/my_account_controller.dart';
import 'package:gic_mobile/pages/competition/presentation/views/my_account/reset_success_view.dart';
import 'package:gic_mobile/pages/fund_transfer/domain/entity/fund_transfer_account_entity.dart';
import 'package:gic_mobile/pages/fund_transfer/presentation/views/account_select_view.dart';
import 'package:gic_mobile/routes/route_group/competition_routes.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ResetEquityController extends GetxController {
  late String competitionId;

  static String updateAmountDebounceTag = 'update-amount-debounce-tag';

  final competitionTnc = Rxn();
  final userData = Rxn<CompetitionParticipantEntity>();
  final resetInfo = Rxn<CompetitionResetInfoEntity>();

  final accountsList = <FundTransferAccountEntity>[].obs;

  final isLoadingSubmit = false.obs;
  final isLoadingGetAccount = false.obs;
  final canSubmit = false.obs;
  final selectedWalletFrom = Rxn<FundTransferAccountEntity>();
  final selectedWalletTo = Rxn<FundTransferAccountEntity>();

  final formKey = GlobalKey<FormState>();
  final amountCtrl = TextEditingController();
  final amountErrMsg = Rxn<String>();
  final balanceValue = 0.0.obs;

  final ICompetitionRepository repo;

  ResetEquityController(this.repo);

  @override
  void onInit() {
    competitionId = CompetitionRoutes.getIdCompetition();
    if (competitionId.isEmpty) {
      Get.back(closeOverlays: true);
      return;
    }

    getTnc();
    getResetInfo();
    getAccountDetail().then(
      (_) => getAccounts(),
    );

    amountCtrl.addListener(() {
      EasyDebounce.debounce(
        updateAmountDebounceTag,
        const Duration(milliseconds: 500),
        () => updateButtonLockStatus(),
      );
    });

    super.onInit();
  }

  @override
  void dispose() {
    EasyDebounce.cancel(updateAmountDebounceTag);
    super.dispose();
  }

  Future<void> getTnc() async {
    final res = await repo.getPublicFile();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => competitionTnc.value = r.tncCompetition,
    );
  }

  Future<void> getAccountDetail() async {
    isLoadingGetAccount.value = true;
    final res = await repo.getMyAccounts(competitionId: competitionId);
    isLoadingGetAccount.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => userData.value = r,
    );
  }

  Future<void> getAccounts() async {
    isLoadingGetAccount.value = true;
    final res = await repo.getFundTransferAccount();
    isLoadingGetAccount.value = false;

    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      accountsList.value = r;
      selectedWalletFrom.value = r[0];
      balanceValue.value = r[0].balance.toDouble();

      selectedWalletTo.value = r.firstWhere((element) =>
          element.value ==
          (userData.value?.competitionTradeAccount.accountNumber.toString() ??
              ''));

      // biar enggak di-select
      accountsList.value = r
          .where((element) =>
              element.value !=
              (userData.value?.competitionTradeAccount.accountNumber
                      .toString() ??
                  ''))
          .toList();
    });
  }

  Future<void> getResetInfo() async {
    isLoadingGetAccount.value = true;
    final res = await repo.getResetInfo(competitionId: competitionId);
    isLoadingGetAccount.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        resetInfo.value = r;
        amountCtrl.text = r.minimumEquity.toString();
      },
    );
  }

  Future<void> onTapShowTerms() async {
    await Get.to(
      () => TncPdfView(
        title: 'Trade Competition',
        url: competitionTnc.value,
      ),
    );
  }

  Future<void> onTapResetEquity() async {
    isLoadingSubmit.value = true;
    final res = await repo.resetAccount(
      amount: double.tryParse(amountCtrl.text) ?? 0,
      fromType: selectedWalletFrom.value?.type ?? '',
      fromValue: selectedWalletFrom.value?.value ?? '',
      toValue: selectedWalletTo.value?.value ?? '',
      competitionId: competitionId,
    );
    isLoadingSubmit.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) async {
        Utils.isControllerRegisteredThen<MyAccountController>(
          (ctrl) => ctrl.loadData(),
        );

        await Get.off(() => const ResetSuccessView());
      },
    );
  }

  Future<void> onChangeWalletFrom() async {
    final result = await Get.to<String>(
      () => AccountSelectView(
        appBarTitle: 'fundTransfer.selectWallet.from'.tr,
        accountList: accountsList,
        selectedValue: selectedWalletFrom.value?.value,
        onItemTap: (item) {
          if (item.isUsedPromoCode) {
            errorSnackbar('message.error.validateCashbackPromoCode'.tr);
          }

          return !(item.isUsedPromoCode);
        },
      ),
    );

    if (result != null) {
      final selectedItem =
          accountsList.firstWhere((element) => element.value == result);

      selectedWalletFrom.value = selectedItem;

      if (selectedItem.isUsedPromoCode) {
        errorSnackbar('message.error.validateCashbackPromoCode'.tr);
      }

      balanceValue.value = selectedItem.balance.toDouble();
    }

    updateButtonLockStatus();
  }

  void onTapMax() {
    amountCtrl.text = balanceValue.value.toString();
  }

  void updateButtonLockStatus() {
    amountErrMsg.value = null;
    canSubmit.value = false;

    final amount = double.tryParse(amountCtrl.text) ?? 0;
    final minimumEquity = resetInfo.value?.minimumEquity ?? 0;
    if (amount == 0 || amount > balanceValue.value || amount < minimumEquity) {
      canSubmit.value = false;
      return;
    }

    if (selectedWalletFrom.value == selectedWalletTo.value) {
      canSubmit.value = false;
      return;
    }

    if (!(formKey.currentState?.validate() ?? false)) {
      canSubmit.value = false;
      return;
    }

    if (selectedWalletFrom.value?.isUsedPromoCode ?? false) {
      canSubmit.value = false;
      return;
    }

    canSubmit.value = true;
    return;
  }
}
