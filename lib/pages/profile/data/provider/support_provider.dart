import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/profile/domain/entity/profile_support_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum SupportEndpoint {
  getProfileSupport,
}

class SupportRoute implements ApiRouteConfigurable {
  final SupportEndpoint endpoint;

  SupportRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case SupportEndpoint.getProfileSupport:
        return RequestOptions(
          path: '/media-link/help-and-support',
          method: ApiMethod.get,
        );
    }
  }
}

abstract class ISupportProvider {
  Future<Either<String?, ProfileSupportEntity>> getProfileSupport();
}

class SupportProvider implements ISupportProvider {
  final ApiClientService client;

  SupportProvider(this.client);

  @override
  Future<Either<String?, ProfileSupportEntity>> getProfileSupport() async {
    final res = await client.request<ProfileSupportEntity>(
      route: SupportRoute(SupportEndpoint.getProfileSupport),
      decodeData: (data) => ProfileSupportEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }
}
