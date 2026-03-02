import 'package:dartz/dartz.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/pages/exchange/data/exchange_repository.dart';
import 'package:gic_mobile/pages/exchange/presentation/view/filter_sheet_bottom.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/searchable_select.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ExchangeController extends GetxController {
  final unlockButton = false.obs;
  final isLoading = false.obs;
  final guideInfo = Rxn<String>();

  final fromAmountKey = GlobalKey<FormState>();
  final fromAmountCtrl = TextEditingController();

  final toAmountKey = GlobalKey<FormState>();
  final toAmountCtrl = TextEditingController();

  final filterSheetFormKey = GlobalKey<FormState>();
  final slippageCtrl = TextEditingController();
  final slippageValue = 0.0.obs;

  final isoList = RxList<Tuple2<String, String>>();
  final fromIsoSelected = const Tuple2("GICT", "GIC").obs;
  final toIsoSelected = const Tuple2("IDR", "Indonesia Rupiah").obs;

  final balanceValue = Rx<num>(0);
  final walletList = RxList<Tuple2<String, num>>();

  final updateApproximateDebounceTag = 'updateApproximate';
  double approximate = -1;
  DateTime lastApproximate = DateTime(2021);

  final IExchangeRepository repo;

  ExchangeController(this.repo);

  @override
  void onInit() {
    balanceValue.value = 0;

    slippageValue.listen((value) => slippageCtrl.text = value.toString());
    slippageValue.value = 2;

    getBalance();
    getIsoList();
    getGuideInfo();

    fromIsoSelected.listen((_) => updateButtonLockStatus());
    toIsoSelected.listen((_) => updateButtonLockStatus());
    fromAmountCtrl.addListener(() {
      updateButtonLockStatus();

      EasyDebounce.debounce(
        updateApproximateDebounceTag,
        const Duration(milliseconds: 500),
        () => countConversionAmount(),
      );
    });

    super.onInit();
  }

  @override
  void onClose() {
    EasyDebounce.cancel(updateApproximateDebounceTag);

    super.onClose();
  }

  void updateButtonLockStatus() {
    unlockButton.value = false;

    if (walletList.isNotEmpty) {
      balanceValue.value = walletList
          .firstWhere(
              (element) => element.value1 == fromIsoSelected.value.value1)
          .value2;
    }

    final amount = double.tryParse(fromAmountCtrl.text) ?? 0;
    if (amount == 0 || amount > balanceValue.value) {
      unlockButton.value = false;
      return;
    }

    if (toIsoSelected.value == fromIsoSelected.value) {
      unlockButton.value = false;
      return;
    }

    if (!(fromAmountKey.currentState?.validate() ?? false)) {
      unlockButton.value = false;
      return;
    }

    // if (!(amountToKey.currentState?.validate() ?? false)) {
    //   unlockButton.value = false;
    //   return;
    // }

    unlockButton.value = true;
    return;
  }

  Future<void> getGuideInfo() async {
    final res = await repo.getGuideInfo();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => guideInfo.value = r.description,
    );
  }

  Future<void> getBalance() async {
    final res = await repo.getBalance();

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        walletList.value = [
          Tuple2("GICT", r.gicGict),
          Tuple2("IDR", r.primadaxIdr),
          Tuple2("WGICT", r.wgicGict),
        ];
      },
    );

    balanceValue.value = walletList
        .firstWhere((element) => element.value1 == fromIsoSelected.value.value1)
        .value2;
  }

  Future<void> getIsoList() async {
    final result = await repo.getIsoList();

    result.fold(
      (l) => errorSnackbar(l),
      (r) {
        isoList.value = r.map((e) => Tuple2(e.iso, e.name)).toList();

        fromIsoSelected.value = isoList[0];
        toIsoSelected.value = isoList[1];
      },
    );
  }

  Future<void> updateApproximate() async {
    final fromIso = fromIsoSelected.value.value1;
    final toIso = toIsoSelected.value.value1;
    final amount = num.tryParse(fromAmountCtrl.text) ?? 0;

    final res = await repo.getPriceTicker(
      fromIso: fromIso,
      toIso: toIso,
      amount: amount,
    );

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        lastApproximate = DateTime.now();
        approximate = r.toAmount;
      },
    );
  }

  Future<void> countConversionAmount() async {
    // if (Jiffy(lastApproximate).add(seconds: 60).isBefore(DateTime.now())) {
    //   await updateApproximate();
    // }

    // final double conversionAmount =
    //     approximate * (double.tryParse(fromAmountCtrl.text) ?? 0);

    // toAmountCtrl.text = conversionAmount.toString();

    unlockButton.value = false;
    await updateApproximate();
    updateButtonLockStatus();

    toAmountCtrl.text = approximate.toString();
  }

  void onFromIsoChange() {
    Get.to(
      () => SearchableSelect<String>(
        titleText: 'exchange.from'.tr,
        activeItem: fromIsoSelected.value,
        items: isoList,
        btnSelectText: 'btnSelect'.tr,
        onResult: (res) {
          // swap value
          if (res == toIsoSelected.value) {
            toIsoSelected.value = fromIsoSelected.value;
          }
          fromIsoSelected.value = res;
        },
      ),
    );
  }

  void onToIsoChange() {
    Get.to(
      () => SearchableSelect<String>(
        titleText: 'exchange.to'.tr,
        activeItem: toIsoSelected.value,
        items: isoList,
        btnSelectText: 'btnSelect'.tr,
        onResult: (res) {
          // swap value
          if (res == fromIsoSelected.value) {
            fromIsoSelected.value = toIsoSelected.value;
          }
          toIsoSelected.value = res;
        },
      ),
    );
  }

  Future<void> onSubmit() async {
    updateButtonLockStatus();
    if (!unlockButton.value) {
      errorSnackbar('Validation Error');
      return;
    }

    unlockButton.value = false;
    final res = await repo.sendOtc(
      fromIso: fromIsoSelected.value.value1,
      amount: num.tryParse(fromAmountCtrl.text) ?? -1,
      toIso: toIsoSelected.value.value1,
      // toApproximate: approximate,
      // slippagePercentage: slippageValue.value,
    );
    updateButtonLockStatus();

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        Get.off(
          () => TaskSuccessView(
            appBarTitle: 'exchange.verification.title'.tr,
            iconPath: Assets.panaIllustGictP2p,
            isPngImage: true,
            text1: 'wallet.exchange.success'.tr,
            text2: 'exchange.verification.description'.tr,
            text3: 'support@gicindonesia.com',
            textColor2: GicColors.black1,
            textColor3: GicColors.orange1,
            textButton: 'error.backToHomeBtn'.tr,
            onTapButton: () => Utils.getBackToMain(thenToWallet: true),
          ),
        );
      },
    );
  }

  Future<void> showFilter() async {
    await Get.bottomSheet(const FilterSheetBottom());
    slippageCtrl.text = slippageValue.value.toString();
  }

  void onFilterReset() {
    slippageCtrl.text = '2';
  }

  void onFilterSet() {
    slippageValue.value = double.tryParse(slippageCtrl.text) ?? 2;
    Get.back();
  }

  void onTapMax() {
    fromAmountCtrl.text = balanceValue.value.toString();
    updateButtonLockStatus();
  }
}
