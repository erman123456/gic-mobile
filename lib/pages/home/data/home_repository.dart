import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/affiliate/data/affiliate_provider.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/trader_affiliate_percentage_entity.dart';
import 'package:gic_mobile/pages/forex_calendar/data/forex_calendar_provider.dart';
import 'package:gic_mobile/pages/forex_calendar/domain/entity/forex_calendar_entity.dart';
import 'package:gic_mobile/pages/home/data/provider/call_to_action_provider.dart';
import 'package:gic_mobile/pages/home/data/provider/slide_provider.dart';
import 'package:gic_mobile/pages/home/domain/entity/call_to_action_entity.dart';
import 'package:gic_mobile/pages/home/domain/entity/popup_entity.dart';
import 'package:gic_mobile/pages/home/domain/entity/promo_banner_detail_entity.dart';
import 'package:gic_mobile/pages/home/domain/entity/promo_banner_entity.dart';
import 'package:gic_mobile/pages/home/domain/entity/slide_entity.dart';
import 'package:gic_mobile/pages/signal/data/provider/signal_provider.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_detail_entity.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_provider.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_list_entity.dart';
import 'package:gic_mobile/pages/splash/data/splash_provider.dart';
import 'package:gic_mobile/pages/wallet/data/wallet_provider.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/user_balance_entity.dart';

abstract class IHomeRepository {
  Future<Either<String?, UserBalanceEntity>> getBalance();

  Future<Either<String?, TraderAffiliatePercentageEntity>>
      traderAffiliatePercentage();

  Future<Either<String?, MasterListEntity>> getMasterList({
    String? searchPattern,
    int limit,
  });

  Future<Either<String?, List<ProviderDetailEntity>>> getProviderList({
    int? page,
    int? limit,
  });

  Future<Either<String?, List<ForexCalendarEntity>>> getForexCalendarList({
    required int page,
    int? limit,
  });

  Future<Either<String?, List<SlideItem>>> getNews({
    int page,
    int limit,
  });

  Future<Either<String?, List<SlideItem>>> getWebinar({
    int page,
    int limit,
  });

  Future<Either<String?, List<SlideItem>>> getDailyAnalysis({
    int page,
    int limit,
  });

  Future<Either<String?, List<PromoBannerItem>>> getPromoBanner({
    int page,
    int limit,
  });

  Future<Either<String?, PromoBannerDetailEntity>> getPromoBannerDetail({
    required int id,
  });

  Future<Either<String?, List<CallToActionEntity>>> getCallToAction();

  Future<Either<String?, List<PopUpEntity>>> getPointInfos();

  Future<Either<String?, void>> sendAppVersion({
    required String appVersion,
  });
}

class HomeRepository implements IHomeRepository {
  final IWalletProvider walletProvider;
  final IAffiliateProvider affiliateProvider;
  final ISignalProvider signalProvider;
  final ISocialTradeProvider socialTradeProvider;
  final IForexCalendarProvider forexCalendarProvider;
  final ISlideProvider newsProvider;
  final IHomePromoProvider homePromoProvider;
  final ISplashProvider splashProvider;

  HomeRepository(
    this.walletProvider,
    this.affiliateProvider,
    this.signalProvider,
    this.socialTradeProvider,
    this.forexCalendarProvider,
    this.newsProvider,
    this.homePromoProvider,
    this.splashProvider,
  );

  @override
  Future<Either<String?, UserBalanceEntity>> getBalance() async {
    return walletProvider.getBalance();
  }

  @override
  Future<Either<String?, List<ProviderDetailEntity>>> getProviderList({
    int? page,
    int? limit = 5,
  }) {
    return signalProvider.getProviderList(page: page, limit: limit);
  }

  @override
  Future<Either<String?, MasterListEntity>> getMasterList({
    String? searchPattern,
    int limit = 3,
  }) {
    return socialTradeProvider.getMasterList(
      limit: limit,
      search: searchPattern,
    );
  }

  @override
  Future<Either<String?, List<ForexCalendarEntity>>> getForexCalendarList(
      {required int page, int? limit}) {
    return forexCalendarProvider.getForexCalendar(page: page, limit: limit);
  }

  @override
  Future<Either<String?, TraderAffiliatePercentageEntity>>
      traderAffiliatePercentage() async {
    return affiliateProvider.getTraderAffiliatePercentage();
  }

  @override
  Future<Either<String?, List<SlideItem>>> getNews({
    int page = 1,
    int limit = 3,
  }) {
    return newsProvider.getNews(page: page, limit: limit);
  }

  @override
  Future<Either<String?, List<SlideItem>>> getWebinar({
    int page = 1,
    int limit = 3,
  }) {
    return newsProvider.getWebinar(page: page, limit: limit);
  }

  @override
  Future<Either<String?, List<SlideItem>>> getDailyAnalysis({
    int page = 1,
    int limit = 3,
  }) async {
    return newsProvider.getDailyAnalysis(page: page, limit: limit);
  }

  @override
  Future<Either<String?, List<PromoBannerItem>>> getPromoBanner({
    int page = 1,
    int limit = 3,
  }) async {
    return newsProvider.getPromoBanner(page: page, limit: limit);
  }

  @override
  Future<Either<String?, PromoBannerDetailEntity>> getPromoBannerDetail(
      {required int id}) async {
    return newsProvider.getPromoBannerDetailEntity(id: id);
  }

  @override
  Future<Either<String?, List<CallToActionEntity>>> getCallToAction() {
    return homePromoProvider.getCallToAction();
  }

  @override
  Future<Either<String?, List<PopUpEntity>>> getPointInfos() {
    return homePromoProvider.getPointInfos();
  }

  @override
  Future<Either<String?, void>> sendAppVersion({
    required String appVersion,
  }) {
    return splashProvider.sendAppVersion(appVersion: appVersion);
  }
}
