import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/common/entity/app_features_entity.dart';
import 'package:gic_mobile/pages/common/repository/common_repository.dart';
import 'package:gic_mobile/pages/fund_transfer/data/fund_transfer_repository.dart';
import 'package:gic_mobile/pages/fund_transfer/domain/entity/fund_transfer_account_entity.dart';
import 'package:gic_mobile/pages/fund_transfer/domain/entity/fund_transfer_fail_entity.dart';
import 'package:gic_mobile/pages/fund_transfer/presentation/views/account_select_view.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class FundTransferController extends GetxController {
  static String updateAmountDebounceTag = 'update-amount-debounce-tag';

  final accountsListFrom = <FundTransferAccountEntity>[].obs;
  final accountsListTo = <FundTransferAccountEntity>[].obs;

  final isLoadingGetAccount = false.obs;
  final isLoadingFundTransfer = false.obs;
  final unlockButton = false.obs;

  final selectedWalletFrom = Rxn<FundTransferAccountEntity>();
  final selectedWalletTo = Rxn<FundTransferAccountEntity>();

  final formKey = GlobalKey<FormState>();
  final amountCtrl = TextEditingController();
  final amountErrMsg = Rxn<String>();
  final balanceValue = 0.0.obs;
  final appFeatTfToPrimadax = Rxn<AppFeaturesEntity>();
  final appFeatTfFromPrimadax = Rxn<AppFeaturesEntity>();

  final IFundTransferRepository fundTransferRepo;
  final ICommonRepository commonRepo;

  FundTransferController(this.fundTransferRepo, this.commonRepo);

  @override
  void onInit() {
    amountCtrl.addListener(() {
      EasyDebounce.debounce(
        updateAmountDebounceTag,
        const Duration(milliseconds: 500),
        () => updateButtonLockStatus(),
      );
    });

    getAppFeatures().then(
      (value) => _getAccounts(),
    );

    super.onInit();
  }

  Future<void> _getAccounts() async {
    isLoadingGetAccount.value = true;
    final res = await fundTransferRepo.getAccounts();
    isLoadingGetAccount.value = false;

    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      if (appFeatTfFromPrimadax.value?.isActive ?? false) {
        accountsListFrom.value = r;
      } else {
        accountsListFrom.value =
            r.where((element) => element.type != 'PRIMADAXWALLET').toList();
      }
      selectedWalletFrom.value = accountsListFrom[0];
      balanceValue.value = accountsListFrom[0].balance.toDouble();

      if (appFeatTfToPrimadax.value?.isActive ?? false) {
        accountsListTo.value = r;
      } else {
        accountsListTo.value =
            r.where((element) => element.type != 'PRIMADAXWALLET').toList();
      }

      selectedWalletTo.value = accountsListTo[0];
      if (accountsListTo.length >= 2) {
        selectedWalletTo.value = accountsListTo[1];
      }

      updateButtonLockStatus();
    });
  }

  void onTapMax() {
    amountCtrl.text = balanceValue.value.toString();
    updateButtonLockStatus();
  }

  Future<void> onChangeWalletFrom() async {
    final result = await Get.to<String>(
      () => AccountSelectView(
        appBarTitle: 'fundTransfer.selectWallet.from'.tr,
        accountList: accountsListFrom,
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
          accountsListFrom.firstWhere((element) => element.value == result);

      selectedWalletFrom.value = selectedItem;

      if (selectedItem.isUsedPromoCode) {
        errorSnackbar('message.error.validateCashbackPromoCode'.tr);
      }

      balanceValue.value = selectedItem.balance.toDouble();
    }

    updateButtonLockStatus();
  }

  Future<void> onChangeWalletTo() async {
    final result = await Get.to<String>(
      () => AccountSelectView(
        appBarTitle: 'fundTransfer.selectWallet.to'.tr,
        accountList: accountsListTo,
        selectedValue: selectedWalletTo.value?.value,
      ),
    );

    if (result != null) {
      selectedWalletTo.value =
          accountsListTo.firstWhere((element) => element.value == result);
    }

    updateButtonLockStatus();
  }

  void updateButtonLockStatus() {
    amountErrMsg.value = null;
    unlockButton.value = false;

    final amount = double.tryParse(amountCtrl.text) ?? 0;
    if (amount == 0 || amount > balanceValue.value) {
      unlockButton.value = false;
      return;
    }

    if (selectedWalletFrom.value == selectedWalletTo.value) {
      unlockButton.value = false;
      return;
    }

    if (!(formKey.currentState?.validate() ?? false)) {
      unlockButton.value = false;
      return;
    }

    if (selectedWalletFrom.value?.isUsedPromoCode ?? false) {
      unlockButton.value = false;
      return;
    }

    unlockButton.value = true;
    return;
  }

  Future<void> onTapStoreFundTransfer() async {
    AnalyticsHandler.logEvent(name: 'trc_fund_transfer');

    isLoadingFundTransfer.value = true;
    final res = await fundTransferRepo.sendFundTransfer(
      fromType: selectedWalletFrom.value?.type ?? '',
      fromValue: selectedWalletFrom.value?.value ?? '',
      toType: selectedWalletTo.value?.type ?? '',
      toValue: selectedWalletTo.value?.value ?? '',
      amount: double.parse(amountCtrl.text),
    );
    isLoadingFundTransfer.value = false;

    res.fold(
      (l) {
        errorSnackbar(l?.message);

        if (l != null) {
          final dataFail =
              FundTransferFailEntity.fromJson(Utils.stringToJson(l.dataFail));
          amountErrMsg.value = dataFail.amount?.first;
        }
      },
      (r) {
        successSnackbar('fundTransfer.success'.tr);
        amountCtrl.clear();
        Utils.getBackToMain(thenToWallet: true);
      },
    );
  }

  Future<void> getAppFeatures() async {
    final res = await Future.wait([
      commonRepo.getAppFeatures(slug: 'ft_to_primadax'),
      commonRepo.getAppFeatures(slug: 'ft_from_primadax'),
    ]);

    res[0].fold(
      (l) => errorSnackbar(l),
      (r) => appFeatTfToPrimadax.value = r,
    );
    res[1].fold(
      (l) => errorSnackbar(l),
      (r) => appFeatTfFromPrimadax.value = r,
    );
  }
}
