import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/webinar/domain/entity/webinar_activities_entity.dart';
import 'package:gic_mobile/pages/webinar/domain/entity/webinar_detail_entity.dart';

import 'webinar_provider.dart';

abstract class IWebinarRepository {
  Future<Either<String?, List<WebinarActivitiesEntity>>> getActivities({
    num? page,
  });

  Future<Either<String?, WebinarDetailEntity>> getDetail({
    required String id,
    required bool isAuthenticated,
  });

  Future<Either<String?, List<ItemEntity>>> getReferType();

  Future<Either<String?, void>> register({
    required String idWebinar,
    required int referId,
    required String referMessage,
  });
}

class WebinarRepository implements IWebinarRepository {
  final IWebinarProvider webinarProvider;

  WebinarRepository(
    this.webinarProvider,
  );

  @override
  Future<Either<String?, List<WebinarActivitiesEntity>>> getActivities({
    num? page,
  }) async {
    return webinarProvider.getActivities(
        page: page);
  }

  @override
  Future<Either<String?, WebinarDetailEntity>> getDetail({
    required String id,
    required bool isAuthenticated,
  }) async {
    return webinarProvider.getDetail(id: id);
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getReferType() async {
    return webinarProvider.getReferType();
  }

  @override
  Future<Either<String?, void>> register({
    required String idWebinar,
    required int referId,
    required String referMessage,
  }) async {
    return webinarProvider.register(
      idWebinar: idWebinar,
      referId: referId,
      referMessage: referMessage,
    );
  }
}
