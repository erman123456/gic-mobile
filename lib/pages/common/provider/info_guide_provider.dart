import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum InfoGuideEndpoint {
  getInfo,
}

class InfoGuideRoute implements ApiRouteConfigurable {
  final InfoGuideEndpoint endpoint;

  final String? slug;

  InfoGuideRoute(
    this.endpoint, {
    this.slug,
  });

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case InfoGuideEndpoint.getInfo:
        return RequestOptions(
          path: '/info/guide-info/$slug',
          method: ApiMethod.get,
          // extra: noAuth,
        );
    }
  }
}

abstract class IInfoGuideProvider {
  Future<Either<String?, InfoGuideEntity>> getGuideInfo(
      {required String slugName});
}

class InfoGuideProvider implements IInfoGuideProvider {
  final ApiClientService client;

  InfoGuideProvider(this.client);

  Future<Either<String?, InfoGuideEntity>> getInfo(String slug) async {
    final res = await client.request<InfoGuideEntity>(
      route: InfoGuideRoute(InfoGuideEndpoint.getInfo, slug: slug),
      decodeData: (data) => InfoGuideEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getGuideInfo(
      {required String slugName}) {
    return getInfo(slugName);
  }
}
