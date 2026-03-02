import 'package:get/get.dart';
import 'package:gic_mobile/pages/affiliate/data/affiliate_repository.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/detail_bonus_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/detail_trading_cashback_entity.dart';
import 'package:gic_mobile/pages/affiliate/presentation/view/bonus_detail_trading_cashback_view.dart';
import 'package:gic_mobile/pages/affiliate/presentation/view/bonus_detail_view.dart';
import 'package:gic_mobile/pages/common/entity/faq_list_entity.dart';
import 'package:gic_mobile/pages/common/repository/faq_repository.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';

class AffiliateController extends GetxController {
  final btnTabIndex = 0.obs;

  final isShimmer = false.obs;
  final isActive = false.obs;
  final bonusBtnActive = false.obs;
  final affiliateBtnActive = false.obs;
  final rankBtnActive = false.obs;
  final lastWeekTotal = 0.0.obs;
  final lastMonthTotal = 0.0.obs;
  final allTimeTotal = 0.0.obs;

  final listRankBonus = [].obs;

  final faqLists = <FaqListEntity>[].obs;

// repo Api
  final authToken = Get.find<AuthTokenService>();

  final IAffiliateRepository affiliateRepo;
  final IFAQRepository faqRepo;

  AffiliateController(this.affiliateRepo, this.faqRepo);

  @override
  Future<void> onInit() async {
    bonusBtnActive.value = true;

    isShimmer.value = true;
    _getFaq();
    await _traderAffiliate();
    await _marketMakerFreeSharing();
    await _tradingCashBack();
    await _rankBonus();
    await _marketMakerAffiliate();

    isShimmer.value = false;

    super.onInit();
  }

  void switchingDropDown() {
    isActive.value = isActive.value ? false : true;
  }

// trader affiliate
  Future<void> _traderAffiliate() async {
    final res = await affiliateRepo.getTraderAffiliate();
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      lastWeekTotal.value = lastWeekTotal.value + r.lastWeek.toDouble();
      lastMonthTotal.value = lastMonthTotal.value + r.lastMonth.toDouble();
      allTimeTotal.value = allTimeTotal.value + r.allTime.toDouble();
      listRankBonus.add({
        'no': 1,
        'title': 'Trader Affiliate',
        'lastWeek': r.lastWeek.toDouble(),
        'lastMonth': r.lastMonth.toDouble(),
        'allTime': r.allTime.toDouble()
      });
    });
  }

// market maker FreeSharing
  Future<void> _marketMakerFreeSharing() async {
    final res = await affiliateRepo.getMarketMakerFreeSharing();
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      lastWeekTotal.value = lastWeekTotal.value + r.lastWeek.toDouble();
      lastMonthTotal.value = lastMonthTotal.value + r.lastMonth.toDouble();
      allTimeTotal.value = allTimeTotal.value + r.allTime.toDouble();
      listRankBonus.add({
        'no': 2,
        'title': 'Market Maker Fee',
        'lastWeek': r.lastWeek.toDouble(),
        'lastMonth': r.lastMonth.toDouble(),
        'allTime': r.allTime.toDouble()
      });
    });
  }

// Trading Cashback
  Future<void> _tradingCashBack() async {
    final res = await affiliateRepo.getTradingCashBack();
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      lastWeekTotal.value = lastWeekTotal.value + r.lastWeek.toDouble();
      lastMonthTotal.value = lastMonthTotal.value + r.lastMonth.toDouble();
      allTimeTotal.value = allTimeTotal.value + r.allTime.toDouble();
      listRankBonus.add({
        'no': 3,
        'title': 'Trading Cashback',
        'lastWeek': r.lastWeek.toDouble(),
        'lastMonth': r.lastMonth.toDouble(),
        'allTime': r.allTime.toDouble()
      });
    });
  }

// rank bonus
  Future<void> _rankBonus() async {
    final res = await affiliateRepo.getRankBonus();
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      lastWeekTotal.value = lastWeekTotal.value + r.lastWeek.toDouble();
      lastMonthTotal.value = lastMonthTotal.value + r.lastMonth.toDouble();
      allTimeTotal.value = allTimeTotal.value + r.allTime.toDouble();
      listRankBonus.add({
        'no': 4,
        'title': 'Rank Bonus',
        'lastWeek': r.lastWeek.toDouble(),
        'lastMonth': r.lastMonth.toDouble(),
        'allTime': r.allTime.toDouble()
      });
    });
  }

// market maker Affiliate
  Future<void> _marketMakerAffiliate() async {
    final res = await affiliateRepo.getMarketMakerAffiliate();
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      lastWeekTotal.value = lastWeekTotal.value + r.lastWeek.toDouble();
      lastMonthTotal.value = lastMonthTotal.value + r.lastMonth.toDouble();
      allTimeTotal.value = allTimeTotal.value + r.allTime.toDouble();
      listRankBonus.add({
        'no': 5,
        'title': 'Market Maker Affiliate',
        'lastWeek': r.lastWeek.toDouble(),
        'lastMonth': r.lastMonth.toDouble(),
        'allTime': r.allTime.toDouble()
      });
    });
  }

  Future<void> _getFaq() async {
    final res = await faqRepo.getFaq(slugName: 'affiliates');
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      faqLists.value = r;
    });
  }

  Future<void> detailRankBonusVoid(
      {required String endpointName, required String title}) async {
    final detailRankBonus = RefreshControllerHelper<DetailBonusItemEntity>(
      loadList: (page) => affiliateRepo.getDetailRankBonus(
          page: page, endpointName: endpointName),
    );
    Get.to(
      () => BonusDetailView(refreshHelper: detailRankBonus, title: title),
    );
  }

// detail trading cashback
  Future<void> detailTradingCashbackVoid({required String title}) async {
    final detailTradingCashback =
        RefreshControllerHelper<DetailTradingCashbackItemEntity>(
      loadList: (page) => affiliateRepo.getDetailTradingCashback(
        page: page,
      ),
    );
    Get.to(
      () => BonusDetailTradingCashbackView(
        refreshHelper: detailTradingCashback,
        title: title,
      ),
    );
  }

  Future<void> viewDetail(int no, title) async {
    switch (no) {
      case 1:
        return detailRankBonusVoid(
          endpointName: 'trader-affiliate',
          title: title,
        );
      case 2:
        return detailRankBonusVoid(
          endpointName: 'market-maker-fee-sharing',
          title: title,
        );
      case 3:
        return detailTradingCashbackVoid(title: title);
      case 4:
        return detailRankBonusVoid(
          endpointName: 'rank-bonus',
          title: title,
        );
      case 5:
        return detailRankBonusVoid(
          endpointName: 'market-maker-affiliate',
          title: title,
        );
    }
  }

  void onTapAddAccount() {
    GicTradeRoutes.goToAddAccount();
  }

  void onChangeButton(int index) {
    if (index != btnTabIndex.value) {
      btnTabIndex.value = index;
    }
    if (index == 0) {
      bonusBtnActive.value = true;
      affiliateBtnActive.value = false;
      rankBtnActive.value = false;
    } else if (index == 1) {
      bonusBtnActive.value = false;
      affiliateBtnActive.value = true;
      rankBtnActive.value = false;
    } else {
      bonusBtnActive.value = false;
      affiliateBtnActive.value = false;
      rankBtnActive.value = true;
    }
  }
}
