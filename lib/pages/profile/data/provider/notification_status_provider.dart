import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/profile/domain/entity/notification_status_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum NotificationEndpoint {
  getStatus,
  toggleStatus,
}

class NotificationRoute implements ApiRouteConfigurable {
  final NotificationEndpoint endpoint;

  NotificationRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case NotificationEndpoint.getStatus:
        return RequestOptions(
          path: '/user/settings/push-notification',
          method: ApiMethod.get,
        );
      case NotificationEndpoint.toggleStatus:
        return RequestOptions(
          path: '/user/settings/push-notification',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class INotificationStatusProvider {
  Future<Either<String?, bool>> getStatus();

  Future<Either<String?, bool>> switchNotificationStatus();
}

class NotificationStatusProvider implements INotificationStatusProvider {
  final ApiClientService client;

  NotificationStatusProvider(this.client);

  @override
  Future<Either<String?, bool>> getStatus() async {
    final res = await client.request<NotificationStatusEntity>(
      route: NotificationRoute(NotificationEndpoint.getStatus),
      decodeData: (data) => NotificationStatusEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message).map((r) => r.isPushNotificationOn);
  }

  @override
  Future<Either<String?, bool>> switchNotificationStatus() async {
    final res = await client.request<NotificationStatusEntity>(
      route: NotificationRoute(NotificationEndpoint.toggleStatus),
      decodeData: (data) => NotificationStatusEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message).map((r) => r.isPushNotificationOn);
  }
}
