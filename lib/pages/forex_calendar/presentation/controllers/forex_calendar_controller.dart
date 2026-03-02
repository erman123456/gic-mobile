import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/forex_calendar/data/forex_calendar_repo.dart';
import 'package:gic_mobile/pages/forex_calendar/domain/entity/forex_calendar_batch_entity.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';

class ForexCalendarController extends GetxController {
  final IForexCalendarRepository repo;

  ForexCalendarController(this.repo);

  late RefreshControllerHelper<ForexCalendarBatchEntity> forexCalendarHelper =
      RefreshControllerHelper<ForexCalendarBatchEntity>(
    loadList: (page) => repo.getForexCalendarBatch(page: page, limit: 10),
  );

  @override
  void onInit() {
    AnalyticsHandler.logEvent(name: 'trc_gic_kalender_forex');
    super.onInit();
  }
}
