import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/affiliate_detail_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/detail_bonus_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/detail_total_bonus_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/get_level_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/market_maker_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/market_maker_free_sharing_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/rank_bonus_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/rank_detail_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/trade_account_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/trader_affiliate_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/trader_affiliate_percentage_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/detail_trading_cashback_entity.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/trading_cashback_entity.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_history_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum AffiliateEndpoint {
  getTraderAffiliate,
  getTraderAffiliatePercentage,
  getMarketMakerAffiliate,
  getTradingCashBack,
  getMarketMakerFreeSharing,
  getRankBonus,
  getDetailRankBonus,
  getLevel,
  getRank,
  getDetailTraderCashback,
  getDetailLevelBonus,
  getDetailTotalLevelBonus,
  getDownlineHistory,
  getBonusPeriodFilter,
  getTradeAccountRegisterIb,
  getCustomerTypeRegisterIb,
  getCustomerEstimateRegisterIb,
  registerIb,
}

const int page = 1;
const int limit = 30;

class AffiliateRoute implements ApiRouteConfigurable {
  final AffiliateEndpoint endpoint;
  final String affiliateLevel;
  final String endpointName;
  final String params;

  AffiliateRoute(
    this.endpoint, {
    this.affiliateLevel = '',
    this.endpointName = '',
    this.params = '',
  });

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case AffiliateEndpoint.getTraderAffiliate:
        return RequestOptions(
          path: '/user/affiliate/trader-affiliate',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getTraderAffiliatePercentage:
        return RequestOptions(
          path: '/user/trader-affiliate/affiliate-percentage',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getMarketMakerAffiliate:
        return RequestOptions(
          path: '/user/affiliate/market-maker-affiliate',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getTradingCashBack:
        return RequestOptions(
          path: '/user/affiliate/trading-cashback',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getRankBonus:
        return RequestOptions(
          path: '/user/affiliate/rank-bonus',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getMarketMakerFreeSharing:
        return RequestOptions(
          path: '/user/affiliate/market-maker-fee-sharing',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getDetailRankBonus:
        return RequestOptions(
          path: '/user/affiliate/$endpointName/detail',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getLevel:
        return RequestOptions(
          path: '/user/affiliate/all-level',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getRank:
        return RequestOptions(
          path: '/user/affiliate/rank',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getDetailTraderCashback:
        return RequestOptions(
          path: '/user/affiliate/trading-cashback/detail',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getDetailLevelBonus:
        return RequestOptions(
          path: '/user/affiliate/all-downline-bonus/$affiliateLevel',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getDetailTotalLevelBonus:
        return RequestOptions(
          path: '/user/affiliate/total-bonus-level/$affiliateLevel',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getDownlineHistory:
        return RequestOptions(
          path: '/user/affiliate/downline-histories/$params',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getBonusPeriodFilter:
        return RequestOptions(
          path: '/user/affiliate/bonus-period-filter',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getTradeAccountRegisterIb:
        return RequestOptions(
          path: '/user/affiliate/register-ib/accounts',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getCustomerTypeRegisterIb:
        return RequestOptions(
          path: '/user/affiliate/register-ib/option/get-customer',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.getCustomerEstimateRegisterIb:
        return RequestOptions(
          path: '/user/affiliate/register-ib/option/estimate-customer',
          method: ApiMethod.get,
        );
      case AffiliateEndpoint.registerIb:
        return RequestOptions(
          path: '/user/affiliate/register-ib',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class IAffiliateProvider {
  Future<Either<String?, TraderAffiliateEntity>> getTraderAffiliate();

  Future<Either<String?, TraderAffiliatePercentageEntity>>
      getTraderAffiliatePercentage();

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

  Future<Either<String?, List<DetailItemEntity>>> getDetailLevelBonus({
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

class AffiliateProvider implements IAffiliateProvider {
  final ApiClientService client;

  AffiliateProvider(this.client);

  // trader affiliate
  @override
  Future<Either<String?, TraderAffiliateEntity>> getTraderAffiliate() async {
    final res = await client.request<TraderAffiliateEntity>(
      route: AffiliateRoute(AffiliateEndpoint.getTraderAffiliate),
      decodeData: (data) => TraderAffiliateEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  // trader affiliate percentage
  @override
  Future<Either<String?, TraderAffiliatePercentageEntity>>
      getTraderAffiliatePercentage() async {
    final res = await client.request<TraderAffiliatePercentageEntity>(
      route: AffiliateRoute(AffiliateEndpoint.getTraderAffiliatePercentage),
      decodeData: (data) => TraderAffiliatePercentageEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  // Market Maker
  @override
  Future<Either<String?, MarketMakerEntity>> getMarketMakerAffiliate() async {
    final res = await client.request<MarketMakerEntity>(
      route: AffiliateRoute(AffiliateEndpoint.getMarketMakerAffiliate),
      decodeData: (data) => MarketMakerEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  // Trading CashBack
  @override
  Future<Either<String?, TradingCashbackEntity>> getTradingCashBack() async {
    final res = await client.request<TradingCashbackEntity>(
      route: AffiliateRoute(AffiliateEndpoint.getTradingCashBack),
      decodeData: (data) => TradingCashbackEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  // Rank Bonus
  @override
  Future<Either<String?, RankBonusEntity>> getRankBonus() async {
    final res = await client.request<RankBonusEntity>(
      route: AffiliateRoute(AffiliateEndpoint.getRankBonus),
      decodeData: (data) => RankBonusEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  // Market Maker
  @override
  Future<Either<String?, MarketMakerFreeSharingEntity>>
      getMarketMakerFreeSharing() async {
    final res = await client.request<MarketMakerFreeSharingEntity>(
      route: AffiliateRoute(AffiliateEndpoint.getMarketMakerFreeSharing),
      decodeData: (data) => MarketMakerFreeSharingEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  // get detail bonus
  @override
  Future<Either<String?, List<DetailBonusItemEntity>>> getDetailRankBonus(
      {int? page, required String endpointName}) async {
    final formData = {
      'page': page,
      'limit': limit,
      'order': 'ASC',
    };

    final res = await client.requestRecords<DetailBonusItemEntity>(
      route: AffiliateRoute(AffiliateEndpoint.getDetailRankBonus,
          endpointName: endpointName),
      queryParams: formData,
      decodeData: (data) => DetailBonusItemEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  // get detail bonus
  @override
  Future<Either<String?, List<DetailTradingCashbackItemEntity>>>
      getDetailTradingCashback({
    int? page,
    int? limit,
  }) async {
    final formData = {
      'page': page,
      'limit': limit,
      'order': 'ASC',
    };
    final res = await client.requestRecords<DetailTradingCashbackItemEntity>(
      route: AffiliateRoute(AffiliateEndpoint.getDetailTraderCashback),
      queryParams: formData,
      decodeData: (data) => DetailTradingCashbackItemEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  // get level
  @override
  Future<Either<String?, List<GetLevelEntity>>> getLevel() async {
    final res = await client.requestList<GetLevelEntity>(
      route: AffiliateRoute(AffiliateEndpoint.getLevel),
      decodeData: (data) => GetLevelEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  // get Rank
  @override
  Future<Either<String?, RankDetailEntity>> getRank() async {
    final res = await client.request<RankDetailEntity>(
      route: AffiliateRoute(AffiliateEndpoint.getRank),
      decodeData: (data) => RankDetailEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<DetailItemEntity>>> getDetailLevelBonus({
    required String level,
    int? bonusPeriod,
    int? page,
    int? limit,
  }) async {
    final query = {
      'bonus_period': bonusPeriod,
      'page': page,
      'limit': limit,
    };

    final res = await client.request<AffiliateDetailEntity>(
      route: AffiliateRoute(
        AffiliateEndpoint.getDetailLevelBonus,
        affiliateLevel: level,
      ),
      decodeData: (data) => AffiliateDetailEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message).map((r) => r.records);
  }

  @override
  Future<Either<String?, List<GicTradeHistoryItemEntity>>> getDownlineHistory({
    required String email,
    int? page,
    int? limit,
  }) async {
    final query = {
      'page': page,
      'limit': limit,
    };

    final res = await client.requestRecords<GicTradeHistoryItemEntity>(
      route: AffiliateRoute(
        AffiliateEndpoint.getDownlineHistory,
        params: email,
      ),
      decodeData: (data) => GicTradeHistoryItemEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, num>> getDetailTotalLevelBonus({
    required String level,
    int? bonusPeriod,
  }) async {
    final query = {
      'bonus_period': bonusPeriod,
    };

    final res = await client.request<DetailTotalBonusEntity>(
      route: AffiliateRoute(
        AffiliateEndpoint.getDetailTotalLevelBonus,
        affiliateLevel: level,
      ),
      queryParams: query,
      decodeData: (data) => DetailTotalBonusEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message).map((r) => r.totalBonusLevel);
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getBonusPeriodFilter() async {
    final res = await client.requestList<ItemEntity>(
      route: AffiliateRoute(AffiliateEndpoint.getBonusPeriodFilter),
      decodeData: (data) => ItemEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<TradeAccountEntity>>>
      getTradeAccountRegisterIb() async {
    final res = await client.requestList(
      route: AffiliateRoute(AffiliateEndpoint.getTradeAccountRegisterIb),
      decodeData: (data) => TradeAccountEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getCustomerTypeRegisterIb() async {
    final res = await client.requestList<ItemEntity>(
      route: AffiliateRoute(AffiliateEndpoint.getCustomerTypeRegisterIb),
      decodeData: (data) => ItemEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<ItemEntity>>>
      getCustomerEstimateRegisterIb() async {
    final res = await client.requestList<ItemEntity>(
      route: AffiliateRoute(AffiliateEndpoint.getCustomerEstimateRegisterIb),
      decodeData: (data) => ItemEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> registerIb({
    required String accountNumber,
    required int howGetCustomer,
    required int estimateCustomerBring,
    required String urlSocialMedia,
    required String promoCode,
  }) async {
    final data = {
      "account_number": accountNumber,
      "how_get_customer": howGetCustomer,
      "estimate_customer_bring": estimateCustomerBring,
      "url_social_media": urlSocialMedia,
      "promo_code": promoCode,
    };

    final res = await client.requestIgnoreData(
      route: AffiliateRoute(AffiliateEndpoint.registerIb),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }
}
