import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/academy/domain/entity/activities_entity.dart';
import 'package:gic_mobile/pages/academy/domain/entity/class_entity.dart';
import 'package:gic_mobile/pages/academy/domain/entity/module_entity.dart';
import 'package:gic_mobile/pages/academy/domain/entity/post_entity.dart';
import 'package:gic_mobile/pages/academy/domain/entity/schedule_detail_entity.dart';
import 'package:gic_mobile/pages/academy/domain/entity/schedule_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum AcademyEndpoint {
  getClassList,
  getScheduleList,
  getScheduleDetail,
  getModuleList,
  getActivities,
  registerSchedule,
  getPost
}

const int limit = 5;

class AcademyRoute implements ApiRouteConfigurable {
  final AcademyEndpoint endpoint;
  final String prefix;
  final String urlParams1;
  final String urlParams2;

  AcademyRoute(
    this.endpoint, {
    this.urlParams1 = '',
    this.urlParams2 = '',
    this.prefix = '',
  });

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case AcademyEndpoint.getClassList:
        return RequestOptions(
          path: '/academies',
          method: ApiMethod.get,
        );
      case AcademyEndpoint.getScheduleList:
        return RequestOptions(
          path: '/academies/$urlParams1/schedules',
          method: ApiMethod.get,
        );
      case AcademyEndpoint.getScheduleDetail:
        return RequestOptions(
          path: '/academies/$urlParams1/schedules/$urlParams2',
          method: ApiMethod.get,
        );
      case AcademyEndpoint.getModuleList:
        return RequestOptions(
          path: '/academies/$urlParams1/modules',
          method: ApiMethod.get,
        );
      case AcademyEndpoint.getActivities:
        return RequestOptions(
          path: '/academies/activities',
          method: ApiMethod.get,
        );
      case AcademyEndpoint.registerSchedule:
        return RequestOptions(
          path: '/academies/$urlParams1/schedules/$urlParams2',
          method: ApiMethod.post,
        );
      case AcademyEndpoint.getPost:
        return RequestOptions(
          path: '/journal/$prefix/posts',
          method: ApiMethod.get,
        );
    }
  }
}

abstract class IAcademyProvider {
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

class AcademyProvider implements IAcademyProvider {
  final ApiClientService client;

  AcademyProvider(this.client);

// get class list
  @override
  Future<Either<String?, List<ClassEntity>>> getClassList() async {
    final res = await client.requestList<ClassEntity>(
      route: AcademyRoute(AcademyEndpoint.getClassList),
      decodeData: (data) => ClassEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

// get Schedule list
  @override
  Future<Either<String?, List<ScheduleEntity>>> getScheduleList({
    required String id,
    required int page,
    int? limit = limit,
  }) async {
    final formData = {
      'page': page,
      'limit': limit,
    };

    final res = await client.requestRecords<ScheduleEntity>(
      route: AcademyRoute(AcademyEndpoint.getScheduleList, urlParams1: id),
      decodeData: (data) => ScheduleEntity.fromJson(data),
      queryParams: formData,
    );

    return res.leftMap((l) => l?.message);
  }

// get Schedule Detail
  @override
  Future<Either<String?, ScheduleDetailEntity>> getScheduleDetail({
    required String classId,
    required String scheduleId,
  }) async {
    final res = await client.request<ScheduleDetailEntity>(
      route: AcademyRoute(AcademyEndpoint.getScheduleDetail,
          urlParams1: classId, urlParams2: scheduleId),
      decodeData: (data) => ScheduleDetailEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

// get Schedule Detail
  @override
  Future registerSchedule({
    required String classId,
    required String scheduleId,
  }) async {
    final res = await client.requestIgnoreData(
      route: AcademyRoute(
        AcademyEndpoint.registerSchedule,
        urlParams1: classId,
        urlParams2: scheduleId,
      ),
    );
    return res.leftMap((l) => l?.message);
  }

// get Module list
  @override
  Future<Either<String?, List<ModuleEntity>>> getModuleList({
    required String id,
    required int page,
  }) async {
    final formData = {
      'page': page,
      'limit': limit,
    };
    final res = await client.requestRecords(
      route: AcademyRoute(AcademyEndpoint.getModuleList, urlParams1: id),
      decodeData: (data) => ModuleEntity.fromJson(data),
      queryParams: formData,
    );

    return res.leftMap((l) => l?.message);
  }

// get class list
  @override
  Future<Either<String?, List<ActivitiesEntity>>> getActivities({
    required int page,
  }) async {
    final params = {
      'page': page,
      'limit': limit,
    };
    final res = await client.requestRecords<ActivitiesEntity>(
        route: AcademyRoute(AcademyEndpoint.getActivities),
        decodeData: (data) => ActivitiesEntity.fromJson(data),
        queryParams: params);
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<PostEntity>>> getPost({
    required String prefix,
    required int page,
  }) async {
    final formData = {
      'page': page,
      'limit': limit,
    };
    final res = await client.requestRecords<PostEntity>(
      route: AcademyRoute(AcademyEndpoint.getPost, prefix: prefix),
      decodeData: (data) => PostEntity.fromJson(data),
      queryParams: formData,
    );

    return res.leftMap((l) => l?.message);
  }
}
