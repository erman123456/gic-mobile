import 'package:get/get.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/account_detail_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_history_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_open_trade_entity.dart';
import 'package:gic_mobile/pages/gic_verse/data/gic_verse_repository.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/market_status_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/profit_claim_item_entity.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:jiffy/jiffy.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class MyNftDetailController extends GetxController {
  late String idMyNft;

  final pageRefreshController = RefreshController();

  final marketStatus = Rxn<MarketStatusEntity>();

  final detailNft = Rxn<MyNftEntity>();
  final mmDetail = Rxn<AccountDetailEntity>();

  final profitClaimYearSelected = 0.obs;
  final profitClaimYearItems = RxList<ItemEntity>();
  final profitClaimItems = RxList<ProfitClaimItemEntity>();

  final specialClaimYearSelected = 0.obs;
  final specialClaimYearItems = RxList<ItemEntity>();
  final specialClaimItems = RxList<ProfitClaimItemEntity>();

  late RefreshControllerHelper<GicTradeHistoryItemEntity> historyListHelper =
      RefreshControllerHelper<GicTradeHistoryItemEntity>(
    initialRefresh: false,
    loadList: (page) async {
      final res = await repo.getMmHistory(
        accountNumber: detailNft.value?.mmId.toString() ?? '',
        page: page,
        limit: 10,
      );

      return res.map((r) => r.records);
    },
  );

  late RefreshControllerHelper<GicTradeOpenTradeItemEntity>
      openPositionListHelper =
      RefreshControllerHelper<GicTradeOpenTradeItemEntity>(
    initialRefresh: false,
    loadList: (page) async {
      final res = await repo.getMmOpenPosition(
        accountNumber: detailNft.value?.mmId.toString() ?? '',
        page: page,
        limit: 10,
      );

      return res.map((r) => r.records);
    },
  );

  final IGicVerseRepository repo;

  MyNftDetailController(this.repo);

  @override
  void onInit() {
    idMyNft = GicVerseRoutes.getIdMyNft();

    if (idMyNft.isEmpty) {
      Get.back();
      return;
    }

    profitClaimYearSelected.value = Jiffy().year;
    specialClaimYearSelected.value = Jiffy().year;

    detailNft.listen((val) {
      if (val != null) {
        openPositionListHelper.refresh();
        historyListHelper.refresh();
      }
    });

    getMarketStatus();
    getDetailData();

    super.onInit();
  }

  Future<void> getMarketStatus() async {
    final res = await repo.getMarketStatus();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => marketStatus.value = r,
    );
  }

  Future<void> refreshAllData() async {
    detailNft.value = null;
    mmDetail.value = null;
    profitClaimItems.clear();
    specialClaimItems.clear();

    await getDetailData();
    openPositionListHelper.requestRefresh();
    historyListHelper.requestRefresh();

    pageRefreshController.refreshCompleted();
  }

  Future<void> getDetailData() async {
    final res = await repo.getMyNftDetail(idNft: idMyNft);
    res.fold(
      (l) => errorSnackbar(l),
      (r) async {
        detailNft.value = r;
        getMmDetailData(accountNumber: r.mmId.toString());

        await getClaimYears();

        await getProfitClaims(
          idNft: idMyNft,
          year: profitClaimYearSelected.value,
        );

        if (!r.isRarityNormal) {
          await getSpecialClaims(
            idNft: idMyNft,
            year: specialClaimYearSelected.value,
          );
        }
      },
    );
  }

  Future<void> getMmDetailData({required String accountNumber}) async {
    final res = await repo.getMmDetail(accountNumber: accountNumber);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => mmDetail.value = r,
    );
  }

  Future<void> getClaimYears() async {
    final res = await repo.getYearSelection();

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        profitClaimYearItems.value = r;
        specialClaimYearItems.value = r;
      },
    );
  }

  Future<void> getProfitClaims({
    required String idNft,
    required int year,
  }) async {
    final mmId = detailNft.value?.mmId.toString();
    if (mmId == null) {
      errorSnackbar('Error MM ID');
      return;
    }

    final res = await repo.getMyNftProfitClaims(
      idNft: idNft,
      mmId: mmId,
      year: year,
    );

    res.fold(
      (l) => errorSnackbar(l),
      (r) => profitClaimItems.value = r,
    );
  }

  Future<void> claimProfit({
    required String idNft,
    required int year,
    required int month,
  }) async {
    await GicVerseRoutes.goToClaimReward(
      idMyNft: idNft,
      year: year,
      month: month,
      isSpecialClaim: false,
    );

    getProfitClaims(
      idNft: idMyNft,
      year: profitClaimYearSelected.value,
    );
  }

  Future<void> getSpecialClaims({
    required String idNft,
    required int year,
  }) async {
    final batchId = detailNft.value?.batch.id.toString();
    if (batchId == null) {
      errorSnackbar('Error Batch ID');
      return;
    }

    final res = await repo.getMyNftSpecialClaims(
      idNft: idNft,
      batchId: batchId,
      year: year,
    );

    res.fold(
      (l) => errorSnackbar(l),
      (r) => specialClaimItems.value = r,
    );
  }

  Future<void> claimSpecial({
    required String idNft,
    required int year,
    required int month,
  }) async {
    await GicVerseRoutes.goToClaimReward(
      idMyNft: idNft,
      year: year,
      month: month,
      isSpecialClaim: true,
    );

    getSpecialClaims(
      idNft: idMyNft,
      year: specialClaimYearSelected.value,
    );
  }
}
