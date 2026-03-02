import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/app_features_entity.dart';
import 'package:gic_mobile/pages/common/repository/common_repository.dart';
import 'package:gic_mobile/pages/profile/domain/entity/bank_data_entity.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/user_balance_entity.dart';
import 'package:gic_mobile/pages/withdraw/data/withdraw_repo.dart';
import 'package:gic_mobile/routes/route_group/profile_routes.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/fullscreen_select_view.dart';
import 'package:gic_mobile/shared/view/otp_verification_view.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class WithdrawController extends GetxController {
  final userBankList = RxList<BankDataEntity>();
  final userSelectedBank = Rxn<BankDataEntity>();

  final appFeatures = Rxn<AppFeaturesEntity>();

  final formKey = GlobalKey<FormState>();
  final amountCtrl = TextEditingController();

  final Rxn<UserBalanceEntity> userBalance = Rxn();
  final withdrawInfo = Rxn<String>();

  final amountErr = Rxn();

  final IWithdrawRepository repo;
  final ICommonRepository appCommonRepo;

  WithdrawController(this.repo, this.appCommonRepo);

  @override
  void onInit() {
    getAppFeatures();
    getBankList();
    getBalance();
    getWithdrawInfo();

    super.onInit();
  }

  Future<void> getWithdrawInfo() async {
    final res = await repo.getInfoWithdraw();

    res.fold(
      (l) => null,
      (r) => withdrawInfo.value = r.description,
    );
  }

  Future<void> getBankList() async {
    final bankRes = await repo.getBankList();

    bankRes.fold(
      (l) => errorSnackbar(l),
      (r) => userBankList.value = r,
    );
  }

  Future<void> getBalance() async {
    final res = await repo.getBalance();

    res.fold((l) => errorSnackbar(l), (r) {
      userBalance.value = r;
    });
  }

  Future<void> onSelectBankAccount() async {
    Get.to(
      () => FullScreenSelectView<BankDataEntity>(
        title: 'label.withdraw'.tr,
        items: userBankList,
        selectedItem: userSelectedBank.value,
        itemBuilder: (currItem, isSelected) {
          return ListTile(
            title: Text(currItem.bank.bankName),
            subtitle: Text('p.p ${currItem.accountNumber}'),
            trailing: Visibility(
              visible: isSelected,
              child: SvgPicture.asset(
                Assets.check,
                colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
              ),
            ),
            onTap: () {
              userSelectedBank.value = currItem;
              Get.back();
            },
          );
        },
        emptyListBtnLabel: 'btnAddAccount'.tr,
        emptyListTitle: 'gicTrade.nothing.title'.tr,
        emptyListSubtitle: 'label.subTitleNoAccount'.tr,
        emptyListSvgAsset: Assets.panaIllustTreasure,
        emptyListBtnOnTap: () async {
          await ProfileRoutes.goToFormAddBankAccount();

          getBankList();
        },
      ),
    );
  }

  void onTapMax() {
    final idrEstimation = userBalance.value?.primadaxIdr;
    amountCtrl.text = idrEstimation.toString();
  }

  Future<void> sendRequest() async {
    final formValid = formKey.currentState?.validate() ?? false;
    if (!formValid) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    final userSelectedBankValue = userSelectedBank.value;
    if (userSelectedBankValue == null) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_withdraw_idr');

    final amount =
        FormUtils.removeCurrencyFormatter(amountCtrl.text).toDouble();

    await Get.to(
      () => OtpVerificationView(
        appBarTitle: 'withdraw.verification.title'.trParams({'intent': 'IDR'}),
        btnVerifyLabel: 'btnNext'.tr,
        onTapSendEmail: () async {
          final res = await repo.wdOtpEmail(
            bankName: userSelectedBankValue.bank.bankName,
            bankBranch: userSelectedBankValue.bankCity,
            bankAccountName: userSelectedBankValue.accountName,
            bankAccountNumber: userSelectedBankValue.accountNumber,
            amount: amount,
          );
          return res.fold((l) => 1, (r) => r.expirationTime);
        },
        onTapSendSms: () async {
          final res = await repo.wdOtpPhone(
            type: 2,
            bankName: userSelectedBankValue.bank.bankName,
            bankBranch: userSelectedBankValue.bankCity,
            bankAccountName: userSelectedBankValue.accountName,
            bankAccountNumber: userSelectedBankValue.accountNumber,
            amount: amount,
          );
          return res.fold((l) => 1, (r) => r.expirationTime);
        },
        onTapSendWa: () async {
          final res = await repo.wdOtpPhone(
            type: 1,
            bankName: userSelectedBankValue.bank.bankName,
            bankBranch: userSelectedBankValue.bankCity,
            bankAccountName: userSelectedBankValue.accountName,
            bankAccountNumber: userSelectedBankValue.accountNumber,
            amount: amount,
          );
          return res.fold((l) => 1, (r) => r.expirationTime);
        },
        onTapVerify: (email, sms) async {
          final res = await repo.wd(
            bankName: userSelectedBankValue.bank.bankName,
            bankBranch: userSelectedBankValue.bankCity,
            bankAccountName: userSelectedBankValue.accountName,
            bankAccountNumber: userSelectedBankValue.accountNumber,
            amount: amount,
            smsOtp: sms,
            emailOtp: email,
          );

          return res.fold(
            (l) {
              errorSnackbar(l?.message);
              return l?.dataFail;
            },
            (r) async {
              Get.to(
                () => TaskSuccessView(
                  disableBackButton: true,
                  appBarTitle:
                      'withdraw.title'.trParams({'currencyIso': 'IDR'}),
                  iconPath: Assets.panaIllustAtm,
                  isPngImage: true,
                  text1: 'fundTransfer.verification.success.title'
                      .trParams({'currencyIso': 'IDR'}),
                  text2: 'label.withdrawIDR.success.subTitle'.tr,
                  textButton: 'btnRedirect'.trParams({'route': 'Wallet'}),
                  onTapButton: () async =>
                      Utils.getBackToMain(thenToWallet: true),
                ),
              );
              return null;
            },
          );
        },
      ),
    );
  }

  Future<void> getAppFeatures() async {
    final res = await appCommonRepo.getAppFeatures(slug: 'wd_idr');
    res.fold(
      (l) => errorSnackbar(l),
      (r) => appFeatures.value = r,
    );
  }
}
