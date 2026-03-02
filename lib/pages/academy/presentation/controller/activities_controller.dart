import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/academy/data/academy_repository.dart';
import 'package:gic_mobile/pages/academy/domain/entity/activities_entity.dart';
import 'package:gic_mobile/pages/webinar/data/webinar_repository.dart';
import 'package:gic_mobile/pages/webinar/domain/entity/webinar_activities_entity.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';

class ActivitiesController extends GetxController {

// repo Api
  final IAcademyRepository academyRepo;
  final IWebinarRepository webinarRepo;

  ActivitiesController({required this.academyRepo, required this.webinarRepo});

  late RefreshControllerHelper<ActivitiesEntity> activitiesHelper =
      RefreshControllerHelper<ActivitiesEntity>(
    loadList: (page) => academyRepo.getActivities(
      page: page,
    ),
  );

  late RefreshControllerHelper<ActivitiesEntity> activitiesLimitHelper =
      RefreshControllerHelper<ActivitiesEntity>(
    loadList: (page) => academyRepo.getActivities(page: page),
  );

  late RefreshControllerHelper<WebinarActivitiesEntity> webinarHelper =
      RefreshControllerHelper<WebinarActivitiesEntity>(
    loadList: (page) => webinarRepo.getActivities(),
  );

  @override
  void onInit() {
    AnalyticsHandler.logEvent(name: 'trc_gic_academy_aktivitas');

    super.onInit();
  }

  void onTapWebinarShowMore() {
    AcademyRoutes.goToWebinarActivities();
  }

  void onTapWebinarDetail(String id) {
    AcademyRoutes.goToWebinarActivitiesDetail(webinarId: id);
  }
}
