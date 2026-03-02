import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/common/entity/faq_list_entity.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_repository.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_list_entity.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/filter_sheet.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class SocialTradeController extends GetxController {
  final listFaq = <FaqListEntity>[].obs;

  final searchCtrl = TextEditingController();
  final filteredGain = 0.obs;
  final filteredFollower = 0.obs;

  final filterGainList = <ItemEntity>[].obs;
  final filterFollowerList = <ItemEntity>[].obs;

  final searchDebounceTag = 'search-debounce';

  final isFirstLoad = true.obs;

  late RefreshControllerHelper masterListItemRefresh =
      RefreshControllerHelper<MasterListItemEntity>(
    loadList: (page) async {
      final res = await repo.getMasterList(
        page: page,
        gain: filteredGain.value,
        totalFollower: filteredFollower.value,
        search: searchCtrl.text,
      );

      return res.map((r) => r.records);
    },
  );

  final ISocialTradeRepository repo;

  SocialTradeController(this.repo);

  @override
  void onInit() {
    Future.wait([
      getFilterOption(),
      getFaq(),
    ]).then(
      (_) => isFirstLoad.toggle(),
    );

    AnalyticsHandler.logEvent(name: 'trc_gic_social_trade');

    searchCtrl.addListener(searchTextListener);

    super.onInit();
  }

  @override
  void onClose() {
    EasyDebounce.cancel(searchDebounceTag);
    searchCtrl.removeListener(searchTextListener);

    super.onClose();
  }

  void showFilter() {
    Get.bottomSheet(const FilterSheet(), isScrollControlled: true);
  }

  void searchTextListener() {
    const debounceDuration = Duration(milliseconds: 1000);
    EasyDebounce.debounce(searchDebounceTag, debounceDuration, () async {
      masterListItemRefresh.requestRefresh();
    });
  }

  Future<void> getFilterOption() async {
    final res = await repo.getFilterListOption();

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        filterGainList.value = r.gain;
        filterFollowerList.value = r.totalFollower;
      },
    );
  }

  void applyFilter() {
    if (Get.isBottomSheetOpen ?? false) {
      Get.back();
    }

    masterListItemRefresh.requestRefresh();
  }

  void clearFilter() {
    searchCtrl.text = '';
    filteredGain.value = 0;
    filteredFollower.value = 0;

    if (Get.isBottomSheetOpen ?? false) {
      Get.back();
    }

    masterListItemRefresh.requestRefresh();
  }

  Future<void> getFaq() async {
    final res = await repo.getFaq();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => listFaq.value = r,
    );
  }
}
