import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/pin/domain/entity/pin_correct_entity.dart';
import 'package:gic_mobile/pages/pin/domain/entity/pin_status_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum PinEndpoint {
  getStatus,
  setPin,
  switchStatus,
  verify,
}

class PinRoute implements ApiRouteConfigurable {
  final PinEndpoint endpoint;

  PinRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case PinEndpoint.getStatus:
        return RequestOptions(
          path: '/user/pin',
          method: ApiMethod.get,
        );

      case PinEndpoint.setPin:
        return RequestOptions(
          path: '/user/change-pin',
          method: ApiMethod.put,
        );

      case PinEndpoint.switchStatus:
        return RequestOptions(
          path: '/user/enable-disable-pin',
          method: ApiMethod.put,
        );

      case PinEndpoint.verify:
        return RequestOptions(
          path: '/user/verify-pin',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class IPinProvider {
  Future<Either<String?, PinStatusEntity>> getStatus();

  Future<Either<String?, void>> setPin(String pin);

  Future<Either<String?, void>> switchStatus();

  Future<Either<String?, PinCorrectEntity>> verify(String pin);
}

class PinProvider implements IPinProvider {
  final ApiClientService client;

  PinProvider(this.client);

  @override
  Future<Either<String?, PinStatusEntity>> getStatus() async {
    final res = await client.request<PinStatusEntity>(
      route: PinRoute(PinEndpoint.getStatus),
      decodeData: (data) => PinStatusEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> setPin(String pin) async {
    final data = {
      'pin': pin,
    };

    final res = await client.requestIgnoreData(
      route: PinRoute(PinEndpoint.setPin),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> switchStatus() async {
    final res = await client.requestIgnoreData(
      route: PinRoute(PinEndpoint.switchStatus),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, PinCorrectEntity>> verify(String pin) async {
    final data = {
      'pin': pin,
    };

    final res = await client.request<PinCorrectEntity>(
      route: PinRoute(PinEndpoint.verify),
      decodeData: (data) => PinCorrectEntity.fromJson(data),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }
}
