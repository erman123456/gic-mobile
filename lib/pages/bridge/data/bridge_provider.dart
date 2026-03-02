import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/bridge/domain/entity/bridge_currency_info_entity.dart';
import 'package:gic_mobile/pages/bridge/domain/entity/bridge_member_info_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum BridgeEndpoint {
  getMemberInfo,
  getCurrencyInfo,
  sendBurnGict,
  addGict,
  sendConvert,
}

class BridgeRoute implements ApiRouteConfigurable {
  final BridgeEndpoint endpoint;

  BridgeRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case BridgeEndpoint.getMemberInfo:
        return RequestOptions(
          path: '/external/gic-bridge/member-info',
          method: ApiMethod.get,
        );
      case BridgeEndpoint.getCurrencyInfo:
        return RequestOptions(
          path: '/gic-bridge/iso-info',
          method: ApiMethod.get,
        );
      case BridgeEndpoint.sendBurnGict:
        return RequestOptions(
          path: '/gic-bridge/burn-gict',
          method: ApiMethod.post,
        );
      case BridgeEndpoint.addGict:
        return RequestOptions(
          path: '/gic-bridge/add-gict',
          method: ApiMethod.post,
        );
      case BridgeEndpoint.sendConvert:
        return RequestOptions(
          path: '/gic-bridge/convert',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class IBridgeProvider {
  Future<Either<String?, BridgeMemberInfoEntity>> getMemberInfo();

  Future<Either<String?, List<BridgeCurrencyInfoEntity>>> getCurrencyInfo();

  Future<Either<String?, void>> sendBurnGict({required num amount});

  Future<Either<String?, void>> addGict({
    required num amount,
    required String email,
    required int memberId,
  });

  Future<Either<String?, void>> sendConvert({
    required String fromType,
    required String toType,
    required num amount,
  });
}

class BridgeProvider implements IBridgeProvider {
  final ApiClientService client;

  BridgeProvider(this.client);

  @override
  Future<Either<String?, BridgeMemberInfoEntity>> getMemberInfo() async {
    final res = await client.request<BridgeMemberInfoEntity>(
      route: BridgeRoute(BridgeEndpoint.getMemberInfo),
      decodeData: (data) => BridgeMemberInfoEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<BridgeCurrencyInfoEntity>>>
      getCurrencyInfo() async {
    final res = await client.requestList<BridgeCurrencyInfoEntity>(
      route: BridgeRoute(BridgeEndpoint.getCurrencyInfo),
      decodeData: (data) => BridgeCurrencyInfoEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sendBurnGict({
    required num amount,
  }) async {
    final formData = {
      'amount': amount,
    };

    final res = await client.requestIgnoreData(
      route: BridgeRoute(BridgeEndpoint.sendBurnGict),
      data: formData,
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> addGict({
    required num amount,
    required String email,
    required int memberId,
  }) async {
    final formData = {
      'amount': amount,
      'email': email,
      'member_id': memberId,
    };

    final res = await client.requestIgnoreData(
      route: BridgeRoute(BridgeEndpoint.addGict),
      data: formData,
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sendConvert({
    required String fromType,
    required String toType,
    required num amount,
  }) async {
    final formData = {
      'from_type': fromType,
      'to_type': toType,
      'amount': amount,
    };

    final res = await client.requestIgnoreData(
      route: BridgeRoute(BridgeEndpoint.sendConvert),
      data: formData,
    );
    return res.leftMap((l) => l?.message);
  }
}
