import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/exchange/domain/entity/approximate_entity.dart';
import 'package:gic_mobile/pages/exchange/domain/entity/exchange_link_entity.dart';
import 'package:gic_mobile/pages/exchange/domain/entity/iso_entity.dart';
import 'package:gic_mobile/pages/exchange/domain/entity/price_ticker_entity.dart';
import 'package:gic_mobile/pages/wallet/data/wallet_provider.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/user_balance_entity.dart';

import 'exchange_provider.dart';

abstract class IExchangeRepository {
  Future<Either<String?, ExchangeLinkEntity>> getInfo();

  Future<Either<String?, ApproximateEntity>> getApproximate({
    required String fromIso,
    required String toIso,
    required num amount,
  });

  Future<Either<String?, PriceTickerEntity>> getPriceTicker({
    required String fromIso,
    required String toIso,
    required num amount,
  });

  Future<Either<String?, List<IsoEntity>>> getIsoList();

  Future<Either<String?, void>> sendExchange({
    required String fromIso,
    required num fromAmount,
    required String toIso,
    required num toApproximate,
    required num slippagePercentage,
  });

  Future<Either<String?, UserBalanceEntity>> getBalance();

  Future<Either<String?, void>> sendOtc({
    required String fromIso,
    required num amount,
    required String toIso,
  });

  Future<Either<String?, InfoGuideEntity>> getGuideInfo();
}

class ExchangeRepository implements IExchangeRepository {
  final IExchangeProvider exchangeProvider;
  final IWalletProvider walletProvider;
  final IInfoGuideProvider guideProvider;

  ExchangeRepository(
    this.exchangeProvider,
    this.walletProvider,
    this.guideProvider,
  );

  @override
  Future<Either<String?, ExchangeLinkEntity>> getInfo() {
    return exchangeProvider.getInfo();
  }

  @override
  Future<Either<String?, ApproximateEntity>> getApproximate({
    required String fromIso,
    required String toIso,
    required num amount,
  }) async {
    return exchangeProvider.getApproximate(
      fromIso: fromIso,
      toIso: toIso,
      amount: amount,
    );
  }

  @override
  Future<Either<String?, PriceTickerEntity>> getPriceTicker({
    required String fromIso,
    required String toIso,
    required num amount,
  }) async {
    return exchangeProvider.getPriceTicker(
      fromIso: fromIso,
      toIso: toIso,
      amount: amount,
    );
  }

  @override
  Future<Either<String?, List<IsoEntity>>> getIsoList() async {
    return exchangeProvider.getIsoList();
  }

  @override
  Future<Either<String?, void>> sendExchange({
    required String fromIso,
    required num fromAmount,
    required String toIso,
    required num toApproximate,
    required num slippagePercentage,
  }) {
    return exchangeProvider.sendExchange(
      fromIso: fromIso,
      fromAmount: fromAmount,
      toIso: toIso,
      toApproximate: toApproximate,
      slippagePercentage: slippagePercentage,
    );
  }

  @override
  Future<Either<String?, void>> sendOtc({
    required String fromIso,
    required num amount,
    required String toIso,
  }) {
    return exchangeProvider.sendOtc(
      fromIso: fromIso,
      amount: amount,
      toIso: toIso,
    );
  }

  @override
  Future<Either<String?, UserBalanceEntity>> getBalance() async {
    return walletProvider.getBalance();
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getGuideInfo() {
    return guideProvider.getGuideInfo(slugName: 'exchange');
  }
}
