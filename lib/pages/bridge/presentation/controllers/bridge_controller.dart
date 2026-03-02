import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/bridge/data/bridge_repository.dart';
import 'package:gic_mobile/pages/bridge/domain/entity/bridge_currency_info_entity.dart';
import 'package:gic_mobile/pages/bridge/presentation/view/bridge_success.dart';
import 'package:gic_mobile/pages/common/entity/app_features_entity.dart';
import 'package:gic_mobile/pages/common/entity/faq_list_entity.dart';
import 'package:gic_mobile/pages/common/repository/common_repository.dart';
import 'package:gic_mobile/shared/widget/searchable_select.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class BridgeController extends GetxController {
  final isLoading = false.obs;

  final fromAmountKey = GlobalKey<FormState>();
  final fromAmountCtrl = TextEditingController();

  final toAmountKey = GlobalKey<FormState>();
  final faqLists = <FaqListEntity>[].obs;
  final iconPathFrom =
      'https://api.staging.gicindonesia.com/img/gic-bridge/coin.png'.obs;
  final iconPathTo =
      'https://api.staging.gicindonesia.com/img/gic-bridge/coin.png'.obs;
  final balanceFrom = 0.0.obs;
  final balanceTo = 0.0.obs;

  final currencyList = <BridgeCurrencyInfoEntity>[].obs;

  final isoList = RxList<Tuple2<String, String>>();
  final fromIsoSelected = const Tuple2("GICT", "Blockchain").obs;
  final toIsoSelected = const Tuple2("WGICT", "Binance Smart Chain").obs;

  final bridgeInfo = Rxn<String>();
  final appFeatures = Rxn<AppFeaturesEntity>();

  final IBridgeRepository repo;
  final ICommonRepository commonRepo;

  BridgeController(this.repo, this.commonRepo);

  @override
  void onInit() {
    getBridgeInfo();
    getCurrencyInfo();
    _getFaq();
    getAppFeatures();
    super.onInit();
  }

  Future<void> getBridgeInfo() async {
    final res = await repo.getInfoBridge();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => bridgeInfo.value = r.description,
    );
  }

  Future<void> getCurrencyInfo() async {
    final result = await repo.getCurrencyInfo();

    result.fold(
      (l) => errorSnackbar(l),
      (r) {
        currencyList.value = r;
        isoList.value = r.map((e) => Tuple2(e.iso, e.description)).toList();

        balanceFrom.value = currencyList[0].balance.toDouble();
        iconPathFrom.value = currencyList[0].icon;
        balanceTo.value = currencyList[1].balance.toDouble();
        iconPathTo.value = currencyList[1].icon;

        fromIsoSelected.value = isoList[0];
        toIsoSelected.value = isoList[1];
      },
    );
  }

  Future<void> convert() async {
    if (fromAmountCtrl.text.isEmpty) {
      errorSnackbar('label.quantity'.tr);
      return;
    } else if (double.parse(fromAmountCtrl.text) > balanceFrom.value) {
      errorSnackbar('label.balanceNotSufficient'.tr);
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_bridge');

    isLoading.value = true;
    final amount = fromAmountCtrl.text;
    final result = await repo.convert(
      fromType: fromIsoSelected.value.value1,
      toType: toIsoSelected.value.value1,
      amount: double.parse(amount),
    );
    result.fold((l) => errorSnackbar(l), (r) {
      fromAmountCtrl.clear();
      getCurrencyInfo();
      Get.to(
        () => BridgeSuccess(
          fromIso: fromIsoSelected.value.value1,
          toIso: toIsoSelected.value.value1,
        ),
      );
    });
    isLoading.value = false;
  }

  void onFromIsoChange() {
    Get.to(
      () => SearchableSelect<String>(
        titleText: 'exchange.from'.tr,
        activeItem: fromIsoSelected.value,
        items: isoList,
        useIdForItemList: true,
        btnSelectText: 'btnSelect'.tr,
        onResult: (res) {
          // swap value
          if (res == toIsoSelected.value) {
            toIsoSelected.value = fromIsoSelected.value;
            iconPathTo.value = iconPathFrom.value;
            balanceTo.value = balanceFrom.value;
          }
          final iso = res.value1;
          final indexRek =
              currencyList.indexWhere((element) => element.iso == iso);
          balanceFrom.value = currencyList[indexRek].balance.toDouble();
          iconPathFrom.value = currencyList[indexRek].icon;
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
        useIdForItemList: true,
        btnSelectText: 'btnSelect'.tr,
        onResult: (res) {
          // swap value
          if (res == fromIsoSelected.value) {
            fromIsoSelected.value = toIsoSelected.value;
            iconPathFrom.value = iconPathTo.value;
            balanceFrom.value = balanceTo.value;
          }
          final iso = res.value1;
          final indexRek =
              currencyList.indexWhere((element) => element.iso == iso);
          balanceTo.value = currencyList[indexRek].balance.toDouble();
          iconPathTo.value = currencyList[indexRek].icon;
          toIsoSelected.value = res;
        },
      ),
    );
  }

  Future<void> _getFaq() async {
    final res = await repo.getFaq(slugName: 'gic-bridge');
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      faqLists.value = r;
    });
  }

  Future<void> getAppFeatures() async {
    final res = await commonRepo.getAppFeatures(slug: 'bridge');
    res.fold(
      (l) => errorSnackbar(l),
      (r) => appFeatures.value = r,
    );
  }

  void onTapChangeCoin({
    required String iconFromParam,
    required double balanceFromParam,
    required Tuple2<String, String> isoLabelFromParam,
  }) {
    iconPathFrom.value = iconPathTo.value;
    iconPathTo.value = iconFromParam;
    balanceFrom.value = balanceTo.value;
    balanceTo.value = balanceFromParam;
    fromIsoSelected.value = toIsoSelected.value;
    toIsoSelected.value = isoLabelFromParam;
  }

  void onTapMax() {
    fromAmountCtrl.text = balanceFrom.value.toString();
  }
}
