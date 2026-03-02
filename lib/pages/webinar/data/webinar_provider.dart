import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/webinar/domain/entity/webinar_activities_entity.dart';
import 'package:gic_mobile/pages/webinar/domain/entity/webinar_detail_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum WebinarEndpoint {
  getActivities,
  getDetail,
  getReferType,
  register,
}

class WebinarRoute implements ApiRouteConfigurable {
  final WebinarEndpoint endpoint;
  final bool isToken = AuthTokenService().isAuthenticatedValue;
  String? id;

  WebinarRoute(
    this.endpoint, {
    this.id,
  });

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case WebinarEndpoint.getActivities:
        return RequestOptions(
          path: '/user/webinars/activities',
          method: ApiMethod.get,
          extra: !isToken ? noAuth : null,
        );

      case WebinarEndpoint.getDetail:
        return RequestOptions(
          path: '/webinars/$id/registration',
          method: ApiMethod.get,
          extra: !isToken ? noAuth : null,
        );

      case WebinarEndpoint.getReferType:
        return RequestOptions(
          path: '/webinars/refer-media-dashboard',
          method: ApiMethod.get,
        );

      case WebinarEndpoint.register:
        return RequestOptions(
          path: '/user/webinars/$id/registration',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class IWebinarProvider {
  Future<Either<String?, List<WebinarActivitiesEntity>>> getActivities({
    num? page,
  });

  Future<Either<String?, WebinarDetailEntity>> getDetail({
    required String id,
  });

  Future<Either<String?, List<ItemEntity>>> getReferType();

  Future<Either<String?, void>> register({
    required String idWebinar,
    required int referId,
    required String referMessage,
  });
}

class WebinarProvider implements IWebinarProvider {
  final ApiClientService client;

  WebinarProvider(this.client);

  @override
  Future<Either<String?, List<WebinarActivitiesEntity>>> getActivities(
      {num? page}) async {
    final query = {
      'page': page,
      'limit': 10,
    };

    final res = await client.requestRecords<WebinarActivitiesEntity>(
      queryParams: query,
      route: WebinarRoute(WebinarEndpoint.getActivities),
      decodeData: (data) => WebinarActivitiesEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, WebinarDetailEntity>> getDetail({
    required String id,
  }) async {
    final res = await client.request<WebinarDetailEntity>(
      route: WebinarRoute(
        WebinarEndpoint.getDetail,
        id: id,
      ),
      decodeData: (data) => WebinarDetailEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getReferType() async {
    final res = await client.requestList<ItemEntity>(
      route: WebinarRoute(WebinarEndpoint.getReferType),
      decodeData: (data) => ItemEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> register({
    required String idWebinar,
    required int referId,
    required String referMessage,
  }) async {
    final data = {
      "refer_media": referId,
      "refer_media_additional": referMessage,
    };

    final res = await client.requestIgnoreData(
      route: WebinarRoute(WebinarEndpoint.register, id: idWebinar),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }
}
