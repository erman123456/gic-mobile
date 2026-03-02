import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/pages/common/entity/option_date_filter_entity.dart';
import 'package:gic_mobile/pages/common/repository/common_repository.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_repository.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/activity_item_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_detail_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_detail_history_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/open_order_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/open_trade_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/status_follow_entity.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/services/language_service.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:jiffy/jiffy.dart';

class MasterDetailController extends GetxController {
  late String id;

  final isLoading = false.obs;

  final dateTimeNow = DateTime.now();

  final authToken = Get.find<AuthTokenService>();

  final detailData = Rxn<MasterDetailEntity>();
  final activityItem = Rxn<ActivityItemEntity>();

  late RefreshControllerHelper<OpenOrderItemEntity> openOrderHelper =
      RefreshControllerHelper<OpenOrderItemEntity>(
          loadList: (page) => repo.getOpenOrder(id: id));

  late RefreshControllerHelper<OpenTradeItemEntity> openTradeHelper =
      RefreshControllerHelper<OpenTradeItemEntity>(
          loadList: (page) => repo.getOpenTrade(id: id));

  final statusFollowMaster = Rxn<FollowStatus>();

  final isUserOwnMaster = Rxn<bool>();

  final btnTabIndex = 0.obs;

  final optionDateFilter = RxList<OptionDateFilterEntity>();

  final chartSelected = 0.obs;

  final dateFilterSelected = 2.obs; // default filter activity

  final startDateFilter = Jiffy().subtract(months: 1).dateTime.obs;
  final endDateFilter = Jiffy().dateTime.obs;
  final activityShimmer = false.obs;

  late RefreshControllerHelper<MasterActivityItemEntity> listItemRefresh;

  final ISocialTradeRepository repo;
  final ICommonRepository commonRepo;

  MasterDetailController(this.repo, this.commonRepo);

  @override
  void onInit() {
    id = Get.parameters['id'] ?? '';
    if (id.isEmpty) {
      Get.back();
      return;
    }

    if (authToken.isAuthenticated.value) {
      getStatusFollow();
      checkMasterOwnedStatus();
    }
    getOptionDateFilter();
    getData();
    getActivity();
    getActivityItem();
    openTradeHelper.refresh();
    openOrderHelper.refresh();
    super.onInit();
  }

  Future<void> checkMasterOwnedStatus() async {
    final res = await repo.checkOwnedMaster(idMaster: id);

    res.fold(
      (l) => errorSnackbar(l),
      (r) => isUserOwnMaster.value = r.isOwnedAccount,
    );
  }

  Future<void> getStatusFollow() async {
    final res = await repo.getStatusFollow(id);

    res.fold(
      (l) => errorSnackbar(l),
      (r) => statusFollowMaster.value = r.statusId,
    );
  }

  Future<void> getData() async {
    final res = await repo.getMasterDetail(id);

    res.fold(
      (l) => errorSnackbar(l),
      (r) => {
        detailData.value = r,
        chartSelected.value =
            r.baseData.joinDate.month > dateTimeNow.month ? 1 : 0,
      },
    );
  }

  Future<void> getActivityItem() async {
    activityShimmer.value = true;
    final res = await repo.getActivityItem(
      id: id,
      dateFilter: dateFilterSelected.value,
      startDate: dateFilterSelected.value == 4
          ? Jiffy(startDateFilter.value).format('y-MM-dd')
          : "",
      endDate: dateFilterSelected.value == 4
          ? Jiffy(endDateFilter.value).format('y-MM-dd')
          : "",
    );
    res.fold(
      (l) => errorSnackbar(l),
      (r) => activityItem.value = r,
    );
    activityShimmer.value = false;
  }

  Future<void> getActivity() async {
    listItemRefresh = RefreshControllerHelper<MasterActivityItemEntity>(
      loadList: (page) => repo.getActivity(
        id: id,
        dateFilter: dateFilterSelected.value,
        startDate: dateFilterSelected.value == 4
            ? Jiffy(startDateFilter.value).format('y-MM-dd')
            : "",
        endDate: dateFilterSelected.value == 4
            ? Jiffy(endDateFilter.value).format('y-MM-dd')
            : "",
        page: page,
      ),
    );
  }

  void onChangeTabButton(int index) {
    if (index != btnTabIndex.value) {
      btnTabIndex.value = index;
    }
  }

  Future<void> unfollowMaster(int idMaster) async {
    isLoading.value = true;
    final res = await repo.unfollowMaster(idMaster: idMaster);
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        successSnackbar('socialTrade.unfollow.success'.tr);
        getStatusFollow();
      },
    );
  }

  Future<void> getOptionDateFilter() async {
    final res = await commonRepo.getOptionDateFilter();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => optionDateFilter.value = r,
    );
  }

  void dateFilterSwitcher(int id) async {
    if (id == 4) {
      await showFilterDatePicker();
    }
    dateFilterSelected.value = id;
    getActivityItem();
    // getActivity();
    listItemRefresh.requestRefresh();
    Get.back();
  }

  Future<void> showFilterDatePicker() async {
    final locale = Get.find<LanguageService>();

    final picker = await showDateRangePicker(
      context: Get.context!,
      locale: Locale(locale.currLang.value, ''),
      firstDate: Jiffy().subtract(years: 1).dateTime,
      lastDate: Jiffy().dateTime,
      saveText: 'Save',
      builder: (ctx, child) {
        return Theme(
          data: Get.theme.copyWith(
            appBarTheme: Get.theme.appBarTheme.copyWith(
              color: GicColors.orange1,
            ),
            colorScheme: Get.theme.colorScheme.copyWith(
              primary: GicColors.blue1,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picker != null) {
      startDateFilter.value = picker.start;
      endDateFilter.value = picker.end;
      final formattedStartDate = startDateFilter.value.toDefaultFormat();
      final formattedEndDate = endDateFilter.value.toDefaultFormat();
    }
  }
}
