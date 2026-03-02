import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/exchange/domain/entity/approximate_entity.dart';
import 'package:gic_mobile/pages/exchange/domain/entity/exchange_link_entity.dart';
import 'package:gic_mobile/pages/exchange/domain/entity/iso_entity.dart';
import 'package:gic_mobile/pages/exchange/domain/entity/price_ticker_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum ExchangeEndpoint {
  getInfo,
  getApproximate,
  getPriceTicker,
  getIso,
  sendExchange,
  sendOtc,
}

class ExchangeRoute implements ApiRouteConfigurable {
  final ExchangeEndpoint endpoint;

  ExchangeRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case ExchangeEndpoint.getInfo:
        return RequestOptions(
          path: '/media-link/exchange-info',
          method: ApiMethod.get,
        );
      case ExchangeEndpoint.getApproximate:
        return RequestOptions(
          path: '/user/wallet/exchange/approx-value',
          method: ApiMethod.get,
        );
      case ExchangeEndpoint.getPriceTicker:
        return RequestOptions(
          path: '/otc/ticker',
          method: ApiMethod.get,
        );
      case ExchangeEndpoint.getIso:
        return RequestOptions(
          path: '/user/wallet/exchange/iso-type',
          method: ApiMethod.get,
        );
      case ExchangeEndpoint.sendExchange:
        return RequestOptions(
          path: '/user/wallet/exchange',
          method: ApiMethod.post,
        );
      case ExchangeEndpoint.sendOtc:
        return RequestOptions(
          path: '/otc',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class IExchangeProvider {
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

  Future<Either<String?, void>> sendOtc({
    required String fromIso,
    required num amount,
    required String toIso,
  });
}

class ExchangeProvider implements IExchangeProvider {
  final ApiClientService client;

  ExchangeProvider(this.client);

  @override
  Future<Either<String?, ExchangeLinkEntity>> getInfo() async {
    final res = await client.request<ExchangeLinkEntity>(
      route: ExchangeRoute(ExchangeEndpoint.getInfo),
      decodeData: (data) => ExchangeLinkEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ApproximateEntity>> getApproximate({
    required String fromIso,
    required String toIso,
    required num amount,
  }) async {
    final query = {
      'from_iso': fromIso,
      'to_iso': toIso,
      'amount': amount,
    };

    final res = await client.request<ApproximateEntity>(
      route: ExchangeRoute(ExchangeEndpoint.getApproximate),
      decodeData: (data) => ApproximateEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, PriceTickerEntity>> getPriceTicker({
    required String fromIso,
    required String toIso,
    required num amount,
  }) async {
    final query = {
      'from_iso': fromIso,
      'to_iso': toIso,
      'amount': amount,
    };

    final res = await client.request<PriceTickerEntity>(
      route: ExchangeRoute(ExchangeEndpoint.getPriceTicker),
      decodeData: (data) => PriceTickerEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<IsoEntity>>> getIsoList() async {
    final res = await client.requestList<IsoEntity>(
      route: ExchangeRoute(ExchangeEndpoint.getIso),
      decodeData: (data) => IsoEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sendExchange({
    required String fromIso,
    required num fromAmount,
    required String toIso,
    required num toApproximate,
    required num slippagePercentage,
  }) async {
    final formData = {
      "from_type": fromIso,
      "from_amount": fromAmount,
      "to_type": toIso,
      "approximate_value": toApproximate,
      "slippage_tolerance": slippagePercentage,
    };

    final res = await client.requestIgnoreData(
      route: ExchangeRoute(ExchangeEndpoint.sendExchange),
      data: formData,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sendOtc({
    required String fromIso,
    required num amount,
    required String toIso,
  }) async {
    final formData = {
      "from_iso": fromIso,
      "amount": amount,
      "to_iso": toIso,
    };

    final res = await client.requestIgnoreData(
      route: ExchangeRoute(ExchangeEndpoint.sendOtc),
      data: formData,
    );

    return res.leftMap((l) => l?.message);
  }
}
