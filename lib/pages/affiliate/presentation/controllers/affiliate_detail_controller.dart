import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/affiliate/data/affiliate_repository.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/affiliate_detail_entity.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/routes/route_group/affiliate_routes.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:horizontal_data_table/refresh/hdt_refresh_controller.dart';

class AffiliateDetailController extends GetxController {
  late String? level;

  final tableHorizontalScrollCtrl = Rxn<ScrollController>();
  final tableVerticalScrollCtrl = Rxn<ScrollController>();
  final hdtRefreshCtrl = HDTRefreshController();

  final isFirstLoading = true.obs;
  final Rx<double> totalBonus = 0.0.obs;

  final detailAffiliateList = RxList<DetailItemEntity>();
  int affiliatePage = 1;

  final filterPeriodList = RxList<ItemEntity>();
  final currFilterPeriod = 0.obs;

  IAffiliateRepository repo;

  AffiliateDetailController(this.repo);

  @override
  void onInit() {
    level = Get.arguments['level'];
    if (level == null) {
      Get.back();
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_affiliate_afiliasi_detail');

    Future.wait([
      getTotalBonus(),
      getDetailData(),
      getFilterData(),
    ]).whenComplete(() => isFirstLoading.value = false);

    super.onInit();
  }

  Future<void> getTotalBonus() async {
    final res = await repo.getDetailTotalLevelBonus(
      level: level ?? '',
      bonusPeriod: currFilterPeriod.value,
    );

    res.fold(
      (l) => errorSnackbar(l),
      (r) => totalBonus.value = r.toDouble(),
    );
  }

  Future<void> getDetailData() async {
    final res = await repo.getAffiliateDetail(
      level: level ?? '',
      bonusPeriod: currFilterPeriod.value,
      page: affiliatePage,
      limit: 30,
    );

    res.fold(
      (l) {
        errorSnackbar(l);
        hdtRefreshCtrl.loadFailed();
      },
      (r) {
        if (r.isEmpty) {
          hdtRefreshCtrl.loadNoData();
          return;
        }
        affiliatePage++;
        detailAffiliateList.addAll(r);
        hdtRefreshCtrl.loadComplete();
      },
    );
  }

  Future<void> getFilterData() async {
    final res = await repo.getBonusPeriodFilter();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => filterPeriodList.value = r,
    );
  }

  Future<void> refreshDetailTable() async {
    isFirstLoading.value = true;
    detailAffiliateList.clear();
    affiliatePage = 1;

    await getDetailData();

    hdtRefreshCtrl.refreshCompleted();
    isFirstLoading.value = false;
  }

  Future<void> loadNewDataDetailTable() async {
    getDetailData();
  }

  Future<void> filterApply() async {
    refreshDetailTable();
    getTotalBonus();
    Get.back(canPop: false);
  }

  Future<void> goToDownlineHistory(String email) async {
    if (level == null) {
      return;
    }
    AffiliateRoutes.goToDetailHistory(
      level: level!,
      email: email,
      bonus: totalBonus.toString(),
    );
  }
}
