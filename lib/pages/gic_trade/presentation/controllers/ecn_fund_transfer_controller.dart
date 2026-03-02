import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/app_features_entity.dart';
import 'package:gic_mobile/pages/common/repository/common_repository.dart';
import 'package:gic_mobile/pages/fund_transfer/data/fund_transfer_repository.dart';
import 'package:gic_mobile/pages/fund_transfer/domain/entity/fund_transfer_account_entity.dart';
import 'package:gic_mobile/pages/fund_transfer/domain/entity/fund_transfer_fail_entity.dart';
import 'package:gic_mobile/pages/fund_transfer/presentation/views/account_select_view.dart';
import 'package:gic_mobile/pages/gic_trade/data/gic_trade_repository.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class EcnFundTransferController extends GetxController {
  late String accNumber;

  static String updateAmountDebounceTag = 'update-amount-debounce-tag';

  final accountsListFrom = <FundTransferAccountEntity>[].obs;

  final isLoadingGetAccount = false.obs;
  final isLoadingFundTransfer = false.obs;
  final unlockButton = false.obs;

  final selectedWalletFrom = Rxn<FundTransferAccountEntity>();
  final selectedWalletTo = Rxn<FundTransferAccountEntity>();

  final formKey = GlobalKey<FormState>();
  final amountCtrl = TextEditingController();
  final amountErrMsg = Rxn<String>();
  final balanceValue = 0.0.obs;

  final minDeposit = Rxn<double>();
  final appFeatTfFromPrimadax = Rxn<AppFeaturesEntity>();

  final IFundTransferRepository fundTransferRepo;
  final IGicTradeRepository gicTradeRepo;
  final ICommonRepository commonRepo;

  EcnFundTransferController(
    this.fundTransferRepo,
    this.gicTradeRepo,
    this.commonRepo,
  );

  @override
  void onInit() {
    accNumber = GicTradeRoutes.getAccNumber();

    if (accNumber == '') {
      Get.find();
      return;
    }

    getMinDeposit();

    getAppFeatures().then(
      (_) => _getAccounts(),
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

  Future<void> getMinDeposit() async {
    final res = await gicTradeRepo.getMinimumDepositEcn();

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        minDeposit.value = r.minimumDepositAmount;
        amountCtrl.text = minDeposit.value.toString();
      },
    );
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

      selectedWalletTo.value = r.firstWhere(
        (e) => e.value == accNumber.toString(),
      );
      accountsListFrom.removeWhere((e) => e.value == accNumber.toString());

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
        amountCtrl.clear();

        Get.off(
          () => TaskSuccessView(
            appBarTitle: 'gicTrade.ecn.transferSuccess.appBar'.tr,
            disableBackButton: true,
            isPngImage: true,
            iconPath: Assets.panaIllustDigitalTransformation,
            text1: 'gicTrade.ecn.transferSuccess.text1'.tr,
            text2: 'gicTrade.ecn.transferSuccess.text2'.tr,
            textButton: 'label.finish'.tr,
            onTapButton: () => Get.close(2),
          ),
        );
      },
    );
  }

  Future<void> getAppFeatures() async {
    final res = await commonRepo.getAppFeatures(slug: 'ft_from_primadax');
    res.fold(
      (l) => errorSnackbar(l),
      (r) => appFeatTfFromPrimadax.value = r,
    );
  }
}
