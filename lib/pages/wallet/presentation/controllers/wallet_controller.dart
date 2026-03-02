import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/gic_verse_controller.dart';
import 'package:gic_mobile/pages/wallet/data/wallet_repository.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/asset_entity.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/user_balance_entity.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/wallet_history_entity.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/wallet_journal_entity.dart';
import 'package:gic_mobile/pages/wallet/presentation/views/detail_wallet_transaction.dart';
import 'package:gic_mobile/pages/wallet/presentation/views/filter_sheet.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/services/language_service.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:jiffy/jiffy.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class WalletController extends GetxController {
  final walletRefreshCtrl = RefreshController();

  final isJournalLoading = false.obs;

  final Rxn<UserBalanceEntity> userBalance = Rxn();

  final assetList = <AssetEntity>[].obs;

  // filter obs
  final filterDateText = TextEditingController();
  final Rx<WalletTxType> filterCurrentTxType = WalletTxType.all.obs;
  final startDate = Jiffy().subtract(months: 1).dateTime.obs;
  final endDate = Jiffy().dateTime.obs;
  final Rx<WalletTxStatus> filterCurrentTxStatus = WalletTxStatus.all.obs;

  late RefreshControllerHelper<WalletHistoryEntity> walletJournalHelper =
      RefreshControllerHelper<WalletHistoryEntity>(
    initialRefresh: false,
    loadList: (page) => repo.getHistory(
      dateFrom: Jiffy(startDate.value).format('y-MM-dd'),
      dateTo: Jiffy(endDate.value).format('y-MM-dd'),
      status: filterCurrentTxStatus.value.index,
      method: filterCurrentTxType.value.index,
      page: page,
      limit: 20,
    ),
  );

  final IWalletRepository repo;

  WalletController(this.repo);

  @override
  void onInit() {
    Get.find<AuthTokenService>().onAuthenticated(() {
      getBalance().whenComplete(() => setAssetList());
      walletJournalHelper.refresh();
    });

    super.onInit();
  }

  void resetController() {
    isJournalLoading.value = false;
    userBalance.value = null;
    resetFilter();
  }

  Future<void> refreshAll() async {
    await getBalance().whenComplete(() => setAssetList());
    walletRefreshCtrl.refreshCompleted();
  }

  Future<void> getBalance() async {
    final res = await repo.getBalance();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => userBalance.value = r,
    );
  }

  Future<void> setAssetList() async {
    final balance = userBalance.value;

    Widget assetImage(String path) => DefaultImageAsset(
          asset: path,
          width: 34,
          height: 34,
        );

    if (balance != null) {
      assetList.value = [
        AssetEntity(
          icon: assetImage(Assets.gictCoinImage),
          iso: "GICT",
          name: "GICT",
          rate: balance.gicGictRate,
          change: balance.gicGictChange,
          amount: balance.gicGict,
          idrApproximate: balance.gicGictToIdr,
        ),
        AssetEntity(
          icon: assetImage(Assets.wgictCoinImage),
          iso: "WGICT",
          name: "Wrapped GICT",
          rate: balance.wgicGictRate,
          change: balance.wgicGictChange,
          amount: balance.wgicGict,
          idrApproximate: balance.wgicGictToIdr,
        ),
      ];
    }
  }

  void showFilter() {
    Get.bottomSheet(const FilterSheet(), isScrollControlled: true);
  }

  void resetFilter() {
    filterCurrentTxType.value = WalletTxType.all;
    startDate.value = Jiffy().subtract(months: 1).dateTime;
    endDate.value = Jiffy().dateTime;
    filterCurrentTxStatus.value = WalletTxStatus.all;

    final formattedStartDate = startDate.value.toDefaultFormat();
    final formattedEndDate = endDate.value.toDefaultFormat();
    filterDateText.text = '$formattedStartDate - $formattedEndDate';
  }

  void onFilterApply() {
    walletJournalHelper.requestRefresh();
    Get.back();
  }

  Future<void> showFilterDatePicker() async {
    final locale = Get.find<LanguageService>();

    final picker = await showDateRangePicker(
      context: Get.context!,
      locale: Locale(locale.currLang.value, ''),
      firstDate: Jiffy().subtract(months: 1).dateTime,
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
      startDate.value = picker.start;
      endDate.value = picker.end;
      final formattedStartDate = startDate.value.toDefaultFormat();
      final formattedEndDate = endDate.value.toDefaultFormat();
      filterDateText.text = '$formattedStartDate - $formattedEndDate';
    }
  }

  Future<void> openTransactionDetail(int id) async {
    AnalyticsHandler.logEvent(name: 'trc_wallet_history_detail');

    final res = await repo.getHistoryDetail(id: id.toString());

    res.fold(
      (l) => errorSnackbar(l),
      (r) async {
        await Get.to(
          () => DetailWalletTransaction(item: r),
        );
      },
    );
  }

  Future<void> onMyNftTap() async {
    GicVerseRoutes.goToMain();
    await Utils.delay();
    Utils.isControllerRegisteredThen<GicVerseController>(
      (ctrl) => ctrl.changePage(1),
    );
  }
}
