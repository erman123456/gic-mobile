import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/academy/data/academy_repository.dart';
import 'package:gic_mobile/pages/academy/domain/entity/schedule_detail_entity.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ClassRegisterController extends GetxController {
  final isLoading = false.obs;

  final classId = ''.obs;
  final scheduleId = ''.obs;
  final classTitle = ''.obs;
  final scheduleDetail = Rxn<ScheduleDetailEntity>();

  final IAcademyRepository academyRepo;

  ClassRegisterController({required this.academyRepo});

  @override
  void onInit() {
    classId.value = AcademyRoutes.getClassId();
    scheduleId.value = AcademyRoutes.getScheduleId();
    classTitle.value = AcademyRoutes.getClassTitle();
    if (classId.isEmpty || scheduleId.isEmpty) {
      errorSnackbar('Parameter not satisfied');
      return;
    }
    getScheduleDetail();

    super.onInit();
  }

  Future<void> getScheduleDetail() async {
    final res = await academyRepo.getScheduleDetail(
      classId: classId.value,
      scheduleId: scheduleId.value,
    );
    res.fold(
      (l) => errorSnackbar(l),
      (r) => scheduleDetail.value = r,
    );
  }

  Future<void> sendRegisterSchedule(String scheduleId) async {
    final isAuthenticated = AuthTokenService.to.isAuthenticatedValue;

    if (!isAuthenticated) {
      await Get.toNamed(Routes.login);

      if (AuthTokenService.to.isAuthenticatedValue) {
        await Utils.delay();
        getScheduleDetail();
      }
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_academy_daftar');

    isLoading.value = true;
    final res = await academyRepo.registerSchedule(
      classId: classId.toString(),
      scheduleId: scheduleId,
    );
    isLoading.value = false;
    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        Get.off(
          () => TaskSuccessView(
            appBarTitle: 'academy.schedule.verification.title'.tr,
            iconPath: Assets.panaIllustStartupLife,
            isPngImage: true,
            text1: 'academy.schedule.verification.title'.tr,
            text2: 'academy.schedule.verification.subTitle'.tr,
            textButton: 'error.backToHomeBtn'.tr,
            onTapButton: () => Utils.getBackToMain(thenToHome: true),
          ),
        );
      },
    );
  }
}
