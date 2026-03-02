import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/home/domain/entity/call_to_action_entity.dart';
import 'package:gic_mobile/pages/home/domain/entity/popup_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum HomePromoEndpoint {
  getCallToAction,
  getPointInfos,
}

class HomePromoRoute implements ApiRouteConfigurable {
  final HomePromoEndpoint endpoint;

  HomePromoRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case HomePromoEndpoint.getCallToAction:
        return RequestOptions(
          path: '/call-to-actions',
          method: ApiMethod.get,
        );
      case HomePromoEndpoint.getPointInfos:
        return RequestOptions(
          path: "/home/popup-infos",
          method: ApiMethod.get,
        );
    }
  }
}

abstract class IHomePromoProvider {
  Future<Either<String?, List<CallToActionEntity>>> getCallToAction();

  Future<Either<String?, List<PopUpEntity>>> getPointInfos();
}

class HomePromoProvider implements IHomePromoProvider {
  final ApiClientService client;

  HomePromoProvider(this.client);

  @override
  Future<Either<String?, List<CallToActionEntity>>> getCallToAction() async {
    final res = await client.requestList<CallToActionEntity>(
      route: HomePromoRoute(HomePromoEndpoint.getCallToAction),
      decodeData: (data) => CallToActionEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<PopUpEntity>>> getPointInfos() async {
    final res = await client.requestList<PopUpEntity>(
      route: HomePromoRoute(HomePromoEndpoint.getPointInfos),
      decodeData: (json) => PopUpEntity.fromJson(json),
    );
    return res.leftMap((l) => l?.message);
  }
}
