import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/signal/data/signal_repo.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ProviderDeleteController extends GetxController {
  late String providerId;

  final formKey = GlobalKey<FormState>();
  final nicknameCtrl = TextEditingController();
  final reasonCtrl = TextEditingController();

  final information = Rxn<String>();

  final isLoading = false.obs;

  final ISignalRepository repo;

  ProviderDeleteController(this.repo);

  @override
  void onInit() {
    providerId = SignalRoutes.getIdProvider() ?? '';

    if (providerId.isEmpty) {
      Get.back();
      return;
    }

    final accountName = SignalRoutes.getAccountName() ?? '';
    nicknameCtrl.text = accountName;

    getInfo();

    super.onInit();
  }

  Future<void> getInfo() async {
    final res = await repo.getInfoGuide(slugName: 'info-delete-provider-signal');

    res.fold(
      (l) => errorSnackbar(l),
      (r) => information.value = r.description,
    );
  }

  Future<void> sendDeleteRequest() async {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_signal_delete_provider');

    isLoading.value = true;
    final res = await repo.sendProviderDelete(
      providerId: providerId,
      reason: reasonCtrl.text,
    );

    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => Get.back(result: true),
    );
  }
}
