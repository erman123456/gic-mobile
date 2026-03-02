import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/common/entity/item_detailed_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum SplashEndpoint {
  getSplashInfo,
  sendAppVersion,
}

class SplashRoute implements ApiRouteConfigurable {
  final SplashEndpoint endpoint;

  SplashRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case SplashEndpoint.getSplashInfo:
        return RequestOptions(
          path: '/app-setting/splash-screen',
          method: ApiMethod.get,
        );
      case SplashEndpoint.sendAppVersion:
        return RequestOptions(
          path: '/user/app-version',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class ISplashProvider {
  Future<Either<String?, List<ItemDetailedEntity>>> getSplashInfo();

  Future<Either<String?, void>> sendAppVersion({
    required String appVersion,
  });
}

class SplashProvider implements ISplashProvider {
  final ApiClientService client;

  SplashProvider(this.client);

  @override
  Future<Either<String?, List<ItemDetailedEntity>>> getSplashInfo() async {
    final res = await client.requestList<ItemDetailedEntity>(
      route: SplashRoute(SplashEndpoint.getSplashInfo),
      decodeData: (data) => ItemDetailedEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sendAppVersion({
    required String appVersion,
  }) async {
    final form = {
      "app_version": appVersion,
    };

    final res = await client.requestIgnoreData(
      route: SplashRoute(SplashEndpoint.sendAppVersion),
      data: form,
    );

    return res.leftMap((l) => l?.message);
  }
}
