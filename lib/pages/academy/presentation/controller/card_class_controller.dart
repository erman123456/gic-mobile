import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/academy/data/academy_repository.dart';
import 'package:gic_mobile/pages/academy/domain/entity/module_entity.dart';
import 'package:gic_mobile/pages/academy/domain/entity/schedule_entity.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class CardClassController extends GetxController {
  final isShimmer = true.obs;
  final classId = ''.obs;

  final classTitle = ''.obs;

  final IAcademyRepository academyRepo;

  CardClassController({required this.academyRepo});

  late RefreshControllerHelper<ModuleEntity> tradingMaterialListHelper =
      RefreshControllerHelper<ModuleEntity>(
    initialRefresh: false,
    loadList: (page) =>
        academyRepo.getModuleList(id: classId.value, page: page),
  );

  late RefreshControllerHelper<ScheduleEntity> scheduleListHelper =
      RefreshControllerHelper<ScheduleEntity>(
    initialRefresh: false,
    loadList: (page) =>
        academyRepo.getScheduleList(id: classId.value, page: page),
  );

  @override
  void onInit() {
    classId.value = AcademyRoutes.getClassId();
    classTitle.value = AcademyRoutes.getClassTitle();
    if (classId.isEmpty || classTitle.isEmpty) {
      errorSnackbar('Parameter not satisfied');
      return;
    }
    scheduleListHelper.refresh();
    tradingMaterialListHelper.refresh();
    isShimmer.value = false;

    AnalyticsHandler.logEvent(name: 'trc_gic_academy_kelas');

    super.onInit();
  }
}
