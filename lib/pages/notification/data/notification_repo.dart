import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/notification/data/notification_provider.dart';
import 'package:gic_mobile/pages/notification/domain/entity/notification_entity.dart';

abstract class INotificationRepository {
  Future<Either<String?, List<NotificationEntity>>> getNotificationList({
    int? page,
  });

  Future<Either<String?, List<NotificationEntity>>> getGlobalNotification({
    int? page,
  });

  Future<Either<String?, NotificationEntity>> getNotificationDetail(int id);

  Future<Either<String?, void>> deleteNotificationById(int id);

  Future<Either<String?, void>> deleteNotificationAll();
}

class NotificationRepository implements INotificationRepository {
  final INotificationProvider notificationProvider;

  NotificationRepository(this.notificationProvider);

  @override
  Future<Either<String?, List<NotificationEntity>>> getNotificationList({
    int? page,
  }) async {
    return notificationProvider.getList(page: page);
  }

  @override
  Future<Either<String?, List<NotificationEntity>>> getGlobalNotification({
    int? page,
  }) async {
    return notificationProvider.getGlobalNotification(page: page);
  }

  @override
  Future<Either<String?, NotificationEntity>> getNotificationDetail(
    int id,
  ) async {
    return notificationProvider.getDetail(id);
  }

  @override
  Future<Either<String?, void>> deleteNotificationById(int id) {
    return notificationProvider.deleteNotificationById(id);
  }

  @override
  Future<Either<String?, void>> deleteNotificationAll() {
    return notificationProvider.deleteNotificationAll();
  }
}
