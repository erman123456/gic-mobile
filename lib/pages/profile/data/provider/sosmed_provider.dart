import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/profile/domain/entity/sosmed_status_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum SosmedEndpoint {
  getStatus,
  attach,
  detach,
}

class SosmedRoute implements ApiRouteConfigurable {
  final SosmedEndpoint endpoint;

  SosmedRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case SosmedEndpoint.getStatus:
        return RequestOptions(
          path: '/user/settings/social-media-accounts',
          method: ApiMethod.get,
        );
      case SosmedEndpoint.attach:
        return RequestOptions(
          path: '/user/settings/social-media-accounts/attach',
          method: ApiMethod.post,
        );
      case SosmedEndpoint.detach:
        return RequestOptions(
          path: '/user/settings/social-media-accounts/detach',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class ISosmedProvider {
  Future<Either<String?, SosmedStatusEntity>> getStatus();

  Future<Either<String?, void>> attach({
    required String accessToken,
    required int providerId,
  });

  Future<Either<String?, void>> detach({
    required String password,
    required int providerId,
  });
}

class SosmedProvider implements ISosmedProvider {
  final ApiClientService client;

  SosmedProvider(this.client);

  @override
  Future<Either<String?, SosmedStatusEntity>> getStatus() async {
    final res = await client.request<SosmedStatusEntity>(
      route: SosmedRoute(SosmedEndpoint.getStatus),
      decodeData: (data) => SosmedStatusEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> attach({
    required String accessToken,
    required int providerId,
  }) async {
    final formData = {
      "access_token": accessToken,
      "provider_id": providerId,
    };

    final res = await client.requestIgnoreData(
      route: SosmedRoute(SosmedEndpoint.attach),
      data: formData,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> detach({
    required String password,
    required int providerId,
  }) async {
    final formData = {
      "password": password,
      "provider_id": providerId,
    };

    final res = await client.requestIgnoreData(
      route: SosmedRoute(SosmedEndpoint.detach),
      data: formData,
    );

    return res.leftMap((l) => l?.message);
  }
}
