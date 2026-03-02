import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/common/entity/app_features_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum AppFeaturesEndpoint {
  getAppFeatures,
  getAppFeaturesAll,
}

class AppFeaturesRoute implements ApiRouteConfigurable {
  final AppFeaturesEndpoint endpoint;
  final String params;

  AppFeaturesRoute(this.endpoint, {this.params = ''});

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case AppFeaturesEndpoint.getAppFeatures:
        return RequestOptions(
          path: "/app-features/$params",
          method: ApiMethod.get,
        );
      case AppFeaturesEndpoint.getAppFeaturesAll:
        return RequestOptions(
          path: "/app-features",
          method: ApiMethod.get,
        );
    }
  }
}

abstract class IAppFeaturesProvider {
  Future<Either<String?, AppFeaturesEntity>> getAppFeatures({
    required String slug,
  });

  Future<Either<String?, List<AppFeaturesEntity>>> getAppFeaturesAll();
}

class AppFeaturesProvider implements IAppFeaturesProvider {
  final ApiClientService client;

  AppFeaturesProvider(this.client);

  @override
  Future<Either<String?, AppFeaturesEntity>> getAppFeatures({
    required String slug,
  }) async {
    final res = await client.request<AppFeaturesEntity>(
      route: AppFeaturesRoute(AppFeaturesEndpoint.getAppFeatures, params: slug),
      decodeData: (json) => AppFeaturesEntity.fromJson(json),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<AppFeaturesEntity>>> getAppFeaturesAll() async {
    final res = await client.requestList<AppFeaturesEntity>(
      route: AppFeaturesRoute(AppFeaturesEndpoint.getAppFeaturesAll),
      decodeData: (json) => AppFeaturesEntity.fromJson(json),
    );

    return res.leftMap((l) => l?.message);
  }
}
