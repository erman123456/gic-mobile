import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/profile/data/repo/sosmed_repository.dart';
import 'package:gic_mobile/pages/profile/domain/entity/sosmed_status_entity.dart';
import 'package:gic_mobile/shared/sosmed_login_helper.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ProfileSettingSosmedController extends GetxController {
  final sosmedStatus = Rxn<SosmedStatusEntity>();

  final isLoading = false.obs;
  final isLoadingDetach = false.obs;

  final passwordCtrl = TextEditingController();
  final passwordConfirmationCtrl = TextEditingController();

  final ISosmedRepository repo;

  ProfileSettingSosmedController(this.repo);

  @override
  void onInit() {
    getStatus();

    super.onInit();
  }

  Future<void> getStatus() async {
    isLoading.value = true;
    final res = await repo.getStatus();
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => sosmedStatus.value = r,
    );
  }

  Future<void> attach({required int providerId}) async {
    AnalyticsHandler.logEvent(name: 'trc_pengaturan_medsos');

    showProgressDialog();
    final sosmedRes = await SosmedLoginHelper.login(providerId: providerId);
    showProgressDialog(show: false);

    sosmedRes.fold(
      (l) => errorSnackbar(l),
      (r) async {
        await repo.attach(accessToken: r, providerId: providerId);
        SosmedLoginHelper.logout(providerId: providerId);
        final successMessage = 'profile.sosmedAccount.attachSuccess'.trParams(
            {'provider': SosmedLoginHelper.getProviderName(providerId)});
        successSnackbar(successMessage);

        getStatus();
      },
    );
  }

  Future<void> detach({required int providerId}) async {
    AnalyticsHandler.logEvent(name: 'trc_pengaturan_medsos');

    isLoadingDetach.value = true;
    final res =
        await repo.detach(password: passwordCtrl.text, providerId: providerId);
    isLoadingDetach.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        Get.back(); // get back from password confirmation screen
        getStatus();
      },
    );
  }
}
