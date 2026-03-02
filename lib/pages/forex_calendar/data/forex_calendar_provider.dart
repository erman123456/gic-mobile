import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/forex_calendar/domain/entity/forex_calendar_batch_entity.dart';
import 'package:gic_mobile/pages/forex_calendar/domain/entity/forex_calendar_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum ForexCalendarEndpoint {
  getForexCalendar,
  getForexCalendarBatch,
}

class ForexCalendarRoute implements ApiRouteConfigurable {
  final ForexCalendarEndpoint endpoint;

  ForexCalendarRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case ForexCalendarEndpoint.getForexCalendar:
        return RequestOptions(
          path: '/forex-calendar/economics',
          method: ApiMethod.get,
        );
      case ForexCalendarEndpoint.getForexCalendarBatch:
        return RequestOptions(
          path: '/forex-calendar/economics/details',
          method: ApiMethod.get,
        );
    }
  }
}

abstract class IForexCalendarProvider {
  Future<Either<String?, List<ForexCalendarEntity>>> getForexCalendar({
    required int page,
    int? limit,
  });

  Future<Either<String?, List<ForexCalendarBatchEntity>>>
      getForexCalendarBatch({
    required int page,
    int? limit,
  });
}

class ForexCalendarProvider implements IForexCalendarProvider {
  final ApiClientService client;

  ForexCalendarProvider(this.client);

  @override
  Future<Either<String?, List<ForexCalendarEntity>>> getForexCalendar({
    required int page,
    int? limit = 5,
  }) async {
    final params = {
      'page': page,
      'limit': limit,
    };

    final res = await client.requestRecords<ForexCalendarEntity>(
      route: ForexCalendarRoute(ForexCalendarEndpoint.getForexCalendar),
      decodeData: (data) => ForexCalendarEntity.fromJson(data),
      queryParams: params,
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<ForexCalendarBatchEntity>>>
      getForexCalendarBatch({
    required int page,
    int? limit = 5,
  }) async {
    final params = {
      'page': page,
      'limit': limit,
    };

    final res = await client.requestRecords<ForexCalendarBatchEntity>(
      route: ForexCalendarRoute(ForexCalendarEndpoint.getForexCalendarBatch),
      decodeData: (data) => ForexCalendarBatchEntity.fromJson(data),
      queryParams: params,
    );
    return res.leftMap((l) => l?.message);
  }
}
