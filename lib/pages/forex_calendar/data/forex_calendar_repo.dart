import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/forex_calendar/data/forex_calendar_provider.dart';
import 'package:gic_mobile/pages/forex_calendar/domain/entity/forex_calendar_batch_entity.dart';
import 'package:gic_mobile/pages/forex_calendar/domain/entity/forex_calendar_entity.dart';

abstract class IForexCalendarRepository {
  Future<Either<String?, List<ForexCalendarEntity>>> getForexCalendar(
      {required int page, int? limit});

Future<Either<String?, List<ForexCalendarBatchEntity>>> getForexCalendarBatch(
    {required int page, int? limit});
}


class ForexCalendarRepository implements IForexCalendarRepository {
  final IForexCalendarProvider provider;

  ForexCalendarRepository(
    this.provider,
  );

  @override
  Future<Either<String?, List<ForexCalendarEntity>>> getForexCalendar(
      {required int page, int? limit}) async {
    return provider.getForexCalendar(page: page, limit: limit);
  }
  @override
  Future<Either<String?, List<ForexCalendarBatchEntity>>> getForexCalendarBatch(
      {required int page, int? limit}) async {
    return provider.getForexCalendarBatch(page: page, limit: limit);
  }
}
