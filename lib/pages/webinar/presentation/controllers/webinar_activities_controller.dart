import 'package:get/get.dart';
import 'package:gic_mobile/pages/webinar/data/webinar_repository.dart';
import 'package:gic_mobile/pages/webinar/domain/entity/webinar_activities_entity.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';

class WebinarActivitiesController extends GetxController {
  late RefreshControllerHelper<WebinarActivitiesEntity> activitiesHelper =
      RefreshControllerHelper<WebinarActivitiesEntity>(
    loadList: (page) => repo.getActivities(
      page: page,
    ),
  );

  final IWebinarRepository repo;

  WebinarActivitiesController(this.repo);

  final authToken = Get.find<AuthTokenService>();

  Future<void> onActivityTap(String id) async {
    AcademyRoutes.goToWebinarActivitiesDetail(webinarId: id);
  }
}
