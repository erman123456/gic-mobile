import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/academy/domain/entity/activities_entity.dart';
import 'package:gic_mobile/pages/academy/domain/entity/schedule_detail_entity.dart';
import 'package:gic_mobile/pages/academy/data/provider/academy_provider.dart';
import 'package:gic_mobile/pages/academy/domain/entity/class_entity.dart';
import 'package:gic_mobile/pages/academy/domain/entity/module_entity.dart';
import 'package:gic_mobile/pages/academy/domain/entity/post_entity.dart';
import 'package:gic_mobile/pages/academy/domain/entity/schedule_entity.dart';

abstract class IAcademyRepository {
  Future<Either<String?, List<ClassEntity>>> getClassList();

  Future<Either<String?, List<ScheduleEntity>>> getScheduleList({
    required String id,
    required int page,
    int? limit,
  });

  Future<Either<String?, ScheduleDetailEntity>> getScheduleDetail({
    required String classId,
    required String scheduleId,
  });

  Future registerSchedule({
    required String classId,
    required String scheduleId,
  });

  Future<Either<String?, List<ModuleEntity>>> getModuleList({
    required String id,
    required int page,
  });

  Future<Either<String?, List<ActivitiesEntity>>> getActivities({
    required int page,
  });

  Future<Either<String?, List<PostEntity>>> getPost({
    required String prefix,
    required int page,
  });
}

class AcademyRepository implements IAcademyRepository {
  final IAcademyProvider academyProvider;

  AcademyRepository(
    this.academyProvider,
  );

  @override
  Future<Either<String?, List<ClassEntity>>> getClassList() {
    return academyProvider.getClassList();
  }

  @override
  Future<Either<String?, List<ScheduleEntity>>> getScheduleList({
    required String id,
    required int page,
    int? limit,
  }) {
    return academyProvider.getScheduleList(id: id, page: page, limit: limit);
  }

  @override
  Future<Either<String?, ScheduleDetailEntity>> getScheduleDetail({
    required String classId,
    required String scheduleId,
  }) {
    return academyProvider.getScheduleDetail(
      classId: classId,
      scheduleId: scheduleId,
    );
  }

  @override
  Future registerSchedule({
    required String classId,
    required String scheduleId,
  }) {
    return academyProvider.registerSchedule(
        classId: classId, scheduleId: scheduleId);
  }

  @override
  Future<Either<String?, List<ModuleEntity>>> getModuleList({
    required String id,
    required int page,
  }) {
    return academyProvider.getModuleList(
      id: id,
      page: page,
    );
  }

  @override
  Future<Either<String?, List<ActivitiesEntity>>> getActivities({
    required int page,
  }) {
    return academyProvider.getActivities(page: page);
  }

  @override
  Future<Either<String?, List<PostEntity>>> getPost({
    required String prefix,
    required int page,
  }) {
    return academyProvider.getPost(prefix: prefix, page: page);
  }
}
