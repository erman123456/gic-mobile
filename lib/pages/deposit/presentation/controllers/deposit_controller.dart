import 'package:dartz/dartz.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/adjust_config.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/app_features_entity.dart';
import 'package:gic_mobile/pages/common/repository/common_repository.dart';
import 'package:gic_mobile/pages/deposit/data/deposit_repository.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/amount_recommendation_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/duitku_fail_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/list_options_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/amount_converter_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/send_deposit_entity.dart';
import 'package:gic_mobile/pages/deposit/presentation/views/new/auto_deposit_view.dart';
import 'package:gic_mobile/pages/fund_transfer/domain/entity/fund_transfer_account_entity.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/user_balance_entity.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_webview.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:webview_flutter/webview_flutter.dart';

class DepositController extends GetxController {
  final conversionDebounceTag = 'search-debounce';

  static const String duitkuOvoKey = "OVO";
  static const int depositTypeManual = 1;
  static const int depositTypeAuto = 2;
  static const int depositTypeDuitku = 3;

  static const String autoBcaKey = 'BCAA';

  // tunggu load semua dulu
  final isLoadFirstData = true.obs;

  // moved from manual_deposit_controller
  final receiptFilePath = RxnString();
  final formKey = GlobalKey<FormState>();
  final senderNameCtrl = TextEditingController();
  final senderAccountNumberCtrl = TextEditingController();
  final amountCtrl = TextEditingController();
  final amountCtrlInNum = Rxn<num>(0);
  final amountErr = Rxn<String>();
  final isIdr = true.obs;
  final minAmount = Rxn<MinAmountEntity>();

  final oldIdr = Rxn<num>();
  final oldGict = Rxn<num>();

  final Rxn<Tuple2<int, String>> bankSelection = Rxn();
  late RxList<Tuple2<int, String>> bankList = RxList();

  // final depositMethodList = RxList<BankListEntity>();
  final depositMethod = Rxn<ListOptionsEntity>();
  final depositMethodSection = BankListEntity(
    id: 0,
    code: '',
    name: '',
    depositType: 0,
    icon: '',
    info: '',
    description: '',
    subIcon: '',
    bankInfo: null,
  ).obs;

  final accountList = RxList<FundTransferAccountEntity>();
  final accountToSection = FundTransferAccountEntity(
    type: '',
    value: '',
    name: '',
    credit: 0,
    balance: 0,
    isUsedPromoCode: false,
  ).obs;

  final isDepositSending = false.obs;

  final Rxn<UserBalanceEntity> userBalance = Rxn();
  final depositInfo = Rxn<String>();
  final bankInfo = Rxn<String>();

  final isAppFeaturesLoading = false.obs;
  final featManual = Rxn<AppFeaturesEntity>();
  final featAutoBca = Rxn<AppFeaturesEntity>();
  final featDuitku = Rxn<AppFeaturesEntity>();

  final phoneNumberCtrl = TextEditingController();

  final idrRecommendationList = RxList<AmountEntity>();
  final gictRecommendationList = RxList<AmountEntity>();
  final amountConverter = Rxn<AmountConverterEntity>();
  final isLoadingConversion = false.obs;

  final IDepositRepository repo;
  final ICommonRepository commonRepo;

  DepositController(this.repo, this.commonRepo);

  @override
  void onInit() {
    Future.wait([
      getAppFeatures(),
      // getGuideInfoOvo(),
      getDepositMethod(),
      getBankData(),
      getBalance(),
      getDepositInfo(),
      getBankInfo(),
      getAmountRecommendation(),
      getAccountMt5(),
    ]).then((_) => isLoadFirstData.value = false);

    amountCtrl.addListener(onAmountChange);

    super.onInit();
  }

  @override
  void dispose() {
    EasyDebounce.cancel(conversionDebounceTag);
    amountCtrl.removeListener(onAmountChange);

    super.dispose();
  }

  void validateForm() => formKey.currentState?.validate() ?? false;

  Future<void> getDepositInfo() async {
    final res = await repo.getInfoDeposit();

    res.fold(
      (l) => null,
      (r) => depositInfo.value = r.description,
    );
  }

  Future<void> getBankInfo() async {
    final res = await repo.getInfoBank();

    res.fold(
      (l) => null,
      (r) => bankInfo.value = r.description,
    );
  }

  Future<void> getBalance() async {
    final res = await repo.getBalance();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => userBalance.value = r,
    );
  }

  Future<void> sendDepositRequest() async {
    final required = amountCtrl.text.isNotEmpty &&
        depositMethodSection.value.name.isNotEmpty &&
        accountToSection.value.name.isNotEmpty;
    final validate = required.obs;

    if (depositMethodSection.value.name == duitkuOvoKey) {
      validate.value = required && phoneNumberCtrl.text.isNotEmpty;
    }
    if (depositMethodSection.value.depositType == depositTypeManual) {
      validate.value = required &&
          senderNameCtrl.text.isNotEmpty &&
          receiptFilePath.value != null;
    }

    if (!validate.value) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_deposit_idr_manual');
    AdjustGicConfig.logEvent(eventName: 'adj_deposit_idr_manual');

    final transferPhoto = receiptFilePath.value != null
        ? await Utils.multipartFileFromFilePath(receiptFilePath.value ?? '')
        : '';

    final data = SendDepositEntity(
      bankId: bankSelection.value?.value1 ?? -1,
      accountName: senderNameCtrl.text,
      accountNumber: senderAccountNumberCtrl.text,
      amount: amountConverter.value?.idr ?? -1,
      phoneNumber: phoneNumberCtrl.text,
      paymentMethod: depositMethodSection.value.code,
      toType: accountToSection.value.type,
      toValue: accountToSection.value.value,
      transferPhoto: transferPhoto,
      depositType: depositMethodSection.value.depositType,
      depositId: '${depositMethodSection.value.bankInfo?.depositId}',
    );

    isDepositSending.value = true;
    final result = await repo.sendDeposit(data);
    isDepositSending.value = false;
    result.fold(
      (l) {
        errorSnackbar(l?.message);

        if (l != null) {
          final dataFail =
              DuitkuFailEntity.fromJson(Utils.stringToJson(l.dataFail));
          amountErr.value = dataFail.amount?.first;
        }
      },
      (r) async {
        if (depositMethodSection.value.depositType != depositTypeManual) {
          if (depositMethodSection.value.depositType == depositTypeAuto) {
            return Get.to(() => const AutoDepositView());
          }

          if (depositMethodSection.value.code != autoBcaKey) {
            // Utils.openUrl('${r.topUrl}');
            if (r.topUrl == null) {
              return errorSnackbar('');
            }
            await Get.to(
              () => DefaultWebview(
                url: r.topUrl!,
                title: 'Deposit IDR',
                isJavascriptUnrestricted: true,
                onNavigationRequest: (nav) {
                  if (nav.url.contains('gicindonesia.com/')) {
                    Utils.getBackToMain(thenToWallet: true);
                  }

                  return NavigationDecision.navigate;
                },
              ),
            );

            return Utils.getBackToMain(thenToWallet: true);
          }
        }

        return Get.to(
          () => TaskSuccessView(
            appBarTitle: '${'btnDeposit'.tr} IDR'.tr,
            disableBackButton: true,
            iconPath: Assets.panaIllustAtm,
            isPngImage: true,
            text1: 'deposit.manualSuccess.title'.tr,
            text2: 'deposit.manualSuccess.subtitle'.tr,
            textButton: 'btnRedirect'.trParams({'route': 'label.wallet'.tr}),
            onTapButton: () => Utils.getBackToMain(thenToWallet: true),
          ),
        );
      },
    );
  }

  Future<void> selectReceipt() async {
    await showSelectImageOptionBottomSheetCard(
      onResult: (result) {
        if (result != null) {
          receiptFilePath.value = result;
          Get.back();
        }
      },
    );
  }

  Future<void> getDepositMethod() async {
    final bankRes = await repo.getListOptions();
    bankRes.fold(
      (l) => errorSnackbar(l),
      (r) {
        depositMethod.value = r;
        // for (final item in r.auto) {
        //   depositMethodList.add(item);
        // }
        // for (final item in r.manual) {
        //   depositMethodList.add(item);
        // }
      },
    );
  }

  Future<void> getBankData() async {
    final bankRes = await repo.getBankData();
    bankRes.fold(
      (l) => errorSnackbar(l),
      (r) {
        for (final item in r) {
          bankList.add(Tuple2(item.id, item.bankName));
        }
      },
    );
  }

  Future<void> getAppFeatures() async {
    isAppFeaturesLoading.value = true;
    final res = await commonRepo.getAppFeaturesAll();
    isAppFeaturesLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        featAutoBca.value = r.firstWhere((e) => e.key == 'deposit_idr_auto');
        featManual.value = r.firstWhere((e) => e.key == 'deposit_idr_manual');
        featDuitku.value = r.firstWhere((e) => e.key == 'deposit_idr_duitku');
      },
    );
  }

  Future<void> getAmountRecommendation() async {
    final res = await repo.getAmountRecommendation();
    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        idrRecommendationList.value = r.idr;
        gictRecommendationList.value = r.gict;
        minAmount.value = r.minimumAmount;
      },
    );
  }

  Future<void> getAmountConverter(num amount) async {
    const debounceDuration = Duration(milliseconds: 500);
    EasyDebounce.debounce(conversionDebounceTag, debounceDuration, () async {
      isLoadingConversion.value = true;
      final res = await repo.getAmountConverter(
        amount: amount.toDouble(),
        iso: isIdr.value ? 'IDR' : 'GICT',
      );
      isLoadingConversion.value = false;

      res.fold(
        (l) => errorSnackbar(l),
        (r) => amountConverter.value = r,
      );
    });
  }

  Future<void> getAccountMt5() async {
    final bankRes = await repo.getFundTransferAccounts();
    bankRes.fold(
      (l) => errorSnackbar(l),
      (r) => accountList.value = r,
    );
  }

  // Future<void> getGuideInfoOvo() async {
  //   final res = await repo.getInfoOvo();
  //   res.fold(
  //     (l) => errorSnackbar(l),
  //     (r) => ovoGuideInfo.value = r.description,
  //   );
  // }

  // jalan saat nilai amountCtrl berubah
  void onAmountChange() {
    final amount = FormUtils.removeCurrencyFormatter(
      amountCtrl.text.isEmpty ? '0' : amountCtrl.text,
    );

    if (isIdr.isTrue) {
      oldIdr.value = amount;
    } else {
      oldGict.value = amount;
    }

    getAmountConverter(amount);

    amountCtrlInNum.value = amount;

    final minAmountValue =
        (isIdr.isTrue ? minAmount.value?.idr : minAmount.value?.gict) ?? 0;

    amountErr.value = amount.isLowerThan(minAmountValue)
        ? 'Min. Deposit is $minAmountValue'
        : null;
  }

  void onToggleCurrency() {
    isIdr.toggle();

    final oldValue =
        (isIdr.isTrue ? oldIdr.value?.toString() : oldGict.value?.toString());

    final conversionValue = (isIdr.isTrue
        ? amountConverter.value?.idr.toString()
        : amountConverter.value?.gict.toString());

    amountCtrl.text = oldValue ?? conversionValue ?? '0';
  }
}
