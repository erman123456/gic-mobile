import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_repository.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/manage_master_controller.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class DeleteMasterController extends GetxController {
  late String masterId;

  final formKey = GlobalKey<FormState>();

  final nicknameCtrl = TextEditingController();
  final reasonCtrl = TextEditingController();

  final information = Rxn<String>();

  String tncUrl = '';

  final isLoading = false.obs;

  final ISocialTradeRepository repo;

  DeleteMasterController(this.repo);

  @override
  void onInit() {
    masterId = SocialTradeRoutes.getIdMaster() ?? '';
    if (masterId.isEmpty) {
      Get.back();
      return;
    }

    getMasterDetail();
    getInfo();
    getPublicFile();

    super.onInit();
  }

  Future<void> getMasterDetail() async {
    final res = await repo.getMasterDetail(masterId);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => nicknameCtrl.text = r.baseData.accountName,
    );
  }

  Future<void> sendDeleteRequest() async {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_social_trade_delete_master');
    isLoading.value = true;
    final res = await repo.deleteMaster(
      idMaster: masterId,
      reason: reasonCtrl.text,
    );
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        Utils.isControllerRegisteredThen<ManageMasterController>(
          (ctrl) => ctrl.getAccountsMaster(),
        );
        Get.back();
      },
    );
  }

  Future<void> getInfo() async {
    final res = await repo.getInfoDelete();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => information.value = r.description,
    );
  }

  Future<void> getPublicFile() async {
    final res = await repo.getPublicFile();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => tncUrl = r.tncSocialTrade,
    );
  }

  void onTapTerm() {
    Get.to(
      () => TncPdfView(
        title: 't&c.socialTrade2'.tr,
        subtitle: 't&c.socialTrade2'.tr,
        url: tncUrl,
      ),
    );
  }
}
