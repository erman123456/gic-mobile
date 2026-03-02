import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/affiliate/data/affiliate_provider.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/affiliate_detail_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/detail_bonus_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/get_level_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/market_maker_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/market_maker_free_sharing_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/rank_bonus_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/rank_detail_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/trade_account_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/detail_trading_cashback_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/trader_affiliate_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/trading_cashback_entity.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/common/entity/public_file_entity.dart';
import 'package:gic_mobile/pages/common/provider/public_file_provider.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_history_entity.dart';

abstract class IAffiliateRepository {
  Future<Either<String?, TraderAffiliateEntity>> getTraderAffiliate();

  Future<Either<String?, MarketMakerEntity>> getMarketMakerAffiliate();

  Future<Either<String?, TradingCashbackEntity>> getTradingCashBack();

  Future<Either<String?, RankBonusEntity>> getRankBonus();

  Future<Either<String?, MarketMakerFreeSharingEntity>>
      getMarketMakerFreeSharing();

  Future<Either<String?, List<DetailBonusItemEntity>>> getDetailRankBonus({
    int? page,
    required String endpointName,
  });

  Future<Either<String?, List<DetailTradingCashbackItemEntity>>>
      getDetailTradingCashback({
    int? page,
    int? limit,
  });

  Future<Either<String?, List<GetLevelEntity>>> getLevel();

  Future<Either<String?, RankDetailEntity>> getRank();

  Future<Either<String?, List<DetailItemEntity>>> getAffiliateDetail({
    required String level,
    int? bonusPeriod,
    int? page,
    int? limit,
  });

  Future<Either<String?, List<GicTradeHistoryItemEntity>>> getDownlineHistory({
    required String email,
    int? page,
    int? limit,
  });

  Future<Either<String?, num>> getDetailTotalLevelBonus({
    required String level,
    int? bonusPeriod,
  });

  Future<Either<String?, List<ItemEntity>>> getBonusPeriodFilter();

  Future<Either<String?, List<TradeAccountEntity>>> getTradeAccountRegisterIb();

  Future<Either<String?, PublicFileEntity>> getPublicFile();

  Future<Either<String?, List<ItemEntity>>> getCustomerTypeRegisterIb();

  Future<Either<String?, List<ItemEntity>>> getCustomerEstimateRegisterIb();

  Future<Either<String?, void>> registerIb({
    required String accountNumber,
    required int howGetCustomer,
    required int estimateCustomerBring,
    required String urlSocialMedia,
    required String promoCode,
  });
}

class AffiliateRepository implements IAffiliateRepository {
  final IAffiliateProvider affiliateProvider;
  final IPublicFileProvider publicFileProvider;

  AffiliateRepository(
    this.affiliateProvider,
    this.publicFileProvider,
  );

  // trader affiliate implement
  @override
  Future<Either<String?, TraderAffiliateEntity>> getTraderAffiliate() async {
    return affiliateProvider.getTraderAffiliate();
  }

  // trader affiliate implement
  @override
  Future<Either<String?, MarketMakerEntity>> getMarketMakerAffiliate() async {
    return affiliateProvider.getMarketMakerAffiliate();
  }

  // trading cashback
  @override
  Future<Either<String?, TradingCashbackEntity>> getTradingCashBack() async {
    return affiliateProvider.getTradingCashBack();
  }

  // rank bonus
  @override
  Future<Either<String?, RankBonusEntity>> getRankBonus() async {
    return affiliateProvider.getRankBonus();
  }

  // market maker free sharing
  @override
  Future<Either<String?, MarketMakerFreeSharingEntity>>
      getMarketMakerFreeSharing() async {
    return affiliateProvider.getMarketMakerFreeSharing();
  }

  // detail bonus
  @override
  Future<Either<String?, List<DetailBonusItemEntity>>> getDetailRankBonus({
    int? page = 1,
    required String endpointName,
  }) {
    return affiliateProvider.getDetailRankBonus(
      page: page,
      endpointName: endpointName,
    );
  }

  // detail trading cashback
  @override
  Future<Either<String?, List<DetailTradingCashbackItemEntity>>>
      getDetailTradingCashback({
    int? page = 1,
    int? limit = 15,
  }) {
    return affiliateProvider.getDetailTradingCashback(page: page, limit: limit);
  }

  // affiliate level
  @override
  Future<Either<String?, List<GetLevelEntity>>> getLevel() {
    return affiliateProvider.getLevel();
  }

  // get Rank
  @override
  Future<Either<String?, RankDetailEntity>> getRank() {
    return affiliateProvider.getRank();
  }

  @override
  Future<Either<String?, List<DetailItemEntity>>> getAffiliateDetail({
    required String level,
    int? bonusPeriod,
    int? page,
    int? limit,
  }) {
    return affiliateProvider.getDetailLevelBonus(
      level: level,
      bonusPeriod: bonusPeriod,
      page: page,
      limit: limit,
    );
  }

  @override
  Future<Either<String?, List<GicTradeHistoryItemEntity>>> getDownlineHistory({
    required String email,
    int? page,
    int? limit,
  }) {
    return affiliateProvider.getDownlineHistory(
      email: email,
      page: page,
      limit: limit,
    );
  }

  @override
  Future<Either<String?, num>> getDetailTotalLevelBonus({
    required String level,
    int? bonusPeriod,
  }) {
    return affiliateProvider.getDetailTotalLevelBonus(
      level: level,
      bonusPeriod: bonusPeriod,
    );
  }

  // get Rank
  @override
  Future<Either<String?, List<ItemEntity>>> getBonusPeriodFilter() {
    return affiliateProvider.getBonusPeriodFilter();
  }

  @override
  Future<Either<String?, List<TradeAccountEntity>>>
      getTradeAccountRegisterIb() {
    return affiliateProvider.getTradeAccountRegisterIb();
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getCustomerTypeRegisterIb() {
    return affiliateProvider.getCustomerTypeRegisterIb();
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getCustomerEstimateRegisterIb() {
    return affiliateProvider.getCustomerEstimateRegisterIb();
  }

  @override
  Future<Either<String?, PublicFileEntity>> getPublicFile() async {
    return publicFileProvider.getPublicFile();
  }

  @override
  Future<Either<String?, void>> registerIb({
    required String accountNumber,
    required int howGetCustomer,
    required int estimateCustomerBring,
    required String urlSocialMedia,
    required String promoCode,
  }) {
    return affiliateProvider.registerIb(
      accountNumber: accountNumber,
      howGetCustomer: howGetCustomer,
      estimateCustomerBring: estimateCustomerBring,
      urlSocialMedia: urlSocialMedia,
      promoCode: promoCode,
    );
  }
}
