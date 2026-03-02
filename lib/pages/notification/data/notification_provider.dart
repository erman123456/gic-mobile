import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/notification/domain/entity/notification_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum NotificationEndpoint {
  getList,
  getDetail,
  deleteNotificationById,
  deleteNotificationAll,
  getGlobalNotification
}

class NotificationRoute implements ApiRouteConfigurable {
  final NotificationEndpoint endpoint;
  final String params;

  NotificationRoute(this.endpoint, {this.params = ''});

  @override
  RequestOptions getConfig() {
    final isAuth = Get.find<AuthTokenService>().isAuthenticatedValue;
    switch (endpoint) {
      case NotificationEndpoint.getList:
        return RequestOptions(
          path: '/user/notification/transaction',
          method: ApiMethod.get,
          extra: !isAuth ? noAuth : null,
        );
      case NotificationEndpoint.getDetail:
        return RequestOptions(
          path: '/user/notification/$params',
          method: ApiMethod.get,
        );
      case NotificationEndpoint.deleteNotificationById:
        return RequestOptions(
          path: '/user/notification/$params',
          method: ApiMethod.delete,
        );
      case NotificationEndpoint.deleteNotificationAll:
        return RequestOptions(
          path: '/user/notification/all',
          method: ApiMethod.delete,
        );
      case NotificationEndpoint.getGlobalNotification:
        return RequestOptions(
          path: '/user/notification/global',
          method: ApiMethod.get,
          extra: !isAuth ? noAuth : null,
        );
    }
  }
}

abstract class INotificationProvider {
  Future<Either<String?, List<NotificationEntity>>> getList({int? page});

  Future<Either<String?, List<NotificationEntity>>> getGlobalNotification({int? page});

  Future<Either<String?, NotificationEntity>> getDetail(int id);

  Future<Either<String?, void>> deleteNotificationById(int id);

  Future<Either<String?, void>> deleteNotificationAll();
}

class NotificationProvider implements INotificationProvider {
  final ApiClientService client;

  NotificationProvider(this.client);

  @override
  Future<Either<String?, List<NotificationEntity>>> getList({
    int? page = 1,
  }) async {
    final query = {
      'page': page,
      'limit': 5,
    };

    final res = await client.requestRecords<NotificationEntity>(
      route: NotificationRoute(NotificationEndpoint.getList),
      decodeData: (data) => NotificationEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<NotificationEntity>>> getGlobalNotification({
    int? page = 1,
  }) async {
    final query = {
      'page': page,
      'limit': 4,
    };

    final res = await client.requestRecords<NotificationEntity>(
      route: NotificationRoute(NotificationEndpoint.getGlobalNotification),
      decodeData: (data) => NotificationEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, NotificationEntity>> getDetail(
    int id,
  ) async {
    final res = await client.request<NotificationEntity>(
      route: NotificationRoute(
        NotificationEndpoint.getDetail,
        params: id.toString(),
      ),
      decodeData: (data) => NotificationEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> deleteNotificationById(int id) async {
    final res = await client.requestIgnoreData(
      route: NotificationRoute(
        NotificationEndpoint.deleteNotificationById,
        params: id.toString(),
      ),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> deleteNotificationAll() async {
    final res = await client.requestIgnoreData(
      route: NotificationRoute(NotificationEndpoint.deleteNotificationAll),
    );

    return res.leftMap((l) => l?.message);
  }
}
