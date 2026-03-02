import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/account_detail_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_history_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_open_trade_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum GicVerseV1Endpoint {
  getMmDetail,
  getMmOpenPosition,
  getMmHistory,
}

class GicVerseV1Route implements ApiRouteConfigurable {
  final GicVerseV1Endpoint endpoint;
  final String params;

  GicVerseV1Route(this.endpoint, {this.params = ''});

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case GicVerseV1Endpoint.getMmDetail:
        return RequestOptions(
          path: '/gic-verse/mm/$params',
          method: ApiMethod.get,
        );
      case GicVerseV1Endpoint.getMmHistory:
        return RequestOptions(
          path: '/gic-verse/mm/$params/histories',
          method: ApiMethod.get,
        );
      case GicVerseV1Endpoint.getMmOpenPosition:
        return RequestOptions(
          path: '/gic-verse/mm/$params/open-positions',
          method: ApiMethod.get,
        );
    }
  }
}

abstract class IGicVerseV1Provider {
  Future<Either<String?, AccountDetailEntity>> getMmDetail({
    required String accountNumber,
  });

  Future<Either<String?, GicTradeOpenTradeEntity>> getMmOpenPosition({
    required String accountNumber,
    int? page,
    int? limit,
  });

  Future<Either<String?, GicTradeHistoryEntity>> getMmHistory({
    required String accountNumber,
    int? page,
    int? limit,
  });
}

class GicVerseV1Provider implements IGicVerseV1Provider {
  final ApiClientService client;

  GicVerseV1Provider(this.client);

  @override
  Future<Either<String?, AccountDetailEntity>> getMmDetail({
    required String accountNumber,
  }) async {
    final res = await client.request<AccountDetailEntity>(
      route: GicVerseV1Route(GicVerseV1Endpoint.getMmDetail,
          params: accountNumber),
      decodeData: (data) => AccountDetailEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, GicTradeOpenTradeEntity>> getMmOpenPosition({
    required String accountNumber,
    int? page,
    int? limit,
  }) async {
    final formData = ({
      'limit': 10,
      'page': page,
    });
    final res = await client.request<GicTradeOpenTradeEntity>(
      route: GicVerseV1Route(
        GicVerseV1Endpoint.getMmOpenPosition,
        params: accountNumber,
      ),
      decodeData: (data) => GicTradeOpenTradeEntity.fromJson(data),
      queryParams: formData,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, GicTradeHistoryEntity>> getMmHistory({
    required String accountNumber,
    int? page,
    int? limit,
  }) async {
    final formData = ({
      'page': page,
      'limit': limit,
    });
    final res = await client.request<GicTradeHistoryEntity>(
      route: GicVerseV1Route(
        GicVerseV1Endpoint.getMmHistory,
        params: accountNumber,
      ),
      decodeData: (data) => GicTradeHistoryEntity.fromJson(data),
      queryParams: formData,
    );

    return res.leftMap((l) => l?.message);
  }
}
