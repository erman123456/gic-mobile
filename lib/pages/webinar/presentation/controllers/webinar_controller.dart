import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/webinar/data/webinar_repository.dart';
import 'package:gic_mobile/pages/webinar/domain/entity/webinar_detail_entity.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class WebinarController extends GetxController {
  final userInfo = UserInfoUtils();

  final webinarDetail = Rxn<WebinarDetailEntity>();

  final referralType = const Tuple2(0, '').obs;
  final referralTypes = <Tuple2<int, String>>[].obs;
  final communityNameCtrl = TextEditingController();

  final isLoading = false.obs;
  final webinarId = ''.obs;

  final IWebinarRepository repo;

  WebinarController(this.repo);

  @override
  void onInit() {
    webinarId.value = AcademyRoutes.getWebinarId();

    if (webinarId.isEmpty) {
      Get.back();
      return;
    }

    getDetail(webinarId.value);
    getReferralType();

    super.onInit();
  }

  Future<void> getDetail(String id) async {
    final isAuthenticated = Get.find<AuthTokenService>().isAuthenticated.value;
    final res = await repo.getDetail(id: id, isAuthenticated: isAuthenticated);

    res.fold(
      (l) => errorSnackbar(l),
      (r) => webinarDetail.value = r,
    );
  }

  Future<void> getReferralType() async {
    final res = await repo.getReferType();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => referralTypes.value = r.map((e) => Tuple2(e.id, e.name)).toList(),
    );
  }

  void toRegisterPage({required String webinarId}) {
    final isAuthenticated = Get.find<AuthTokenService>().isAuthenticated.value;

    if (!isAuthenticated) {
      Get.toNamed(Routes.login);
      return;
    }

    AcademyRoutes.goToWebinarRegister(webinarId: webinarId);
  }

  Future<void> tapRegister() async {
    final refId = referralType.value.value1;
    final refMessage = communityNameCtrl.text;

    isLoading.toggle();
    final res = await repo.register(
      idWebinar: webinarId.value,
      referId: refId,
      referMessage: refMessage,
    );
    isLoading.toggle();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => Get.until(ModalRoute.withName(Routes.main)),
    );
  }
}
