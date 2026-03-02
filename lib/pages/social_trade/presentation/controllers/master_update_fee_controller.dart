import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_repository.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/master_detail_controller.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class MasterUpdateFeeController extends GetxController {
  late String idMaster;

  final isLoadingData = false.obs;

  final isLoading = false.obs;
  final canSubmit = true.obs;
  final isAllowProfitShare = false.obs;

  final tncSocialTrade = ''.obs;

  final followerCharge = TextEditingController();

  // Fee Type Method View
  final formKeyFollowFee = GlobalKey<FormState>();
  final feeTypeTab = 0.obs;
  final masterShareValue = 40.0.obs;
  final followerShareValue = 60.0.obs;

  final createProfitSharingInfo = Rxn<String>();
  final createMonthlyInfo = Rxn<String>();

  final ISocialTradeRepository repo;

  MasterUpdateFeeController(this.repo);

  @override
  void onInit() {
    idMaster = Get.arguments[SocialTradeRoutes.id] ?? '';
    if (idMaster.isEmpty) {
      Get.back();
      return;
    }

    Future.wait([
      _getDetailData(),
      _getGuideInfo(),
      _getPublicFile(),
    ]).then((_) => validateFeeTypeForm());

    super.onInit();
  }

  Future<void> _getDetailData() async {
    isLoadingData.value = true;
    final res = await repo.getMasterDetail(idMaster);
    isLoadingData.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        followerCharge.text = r.baseData.subscriberFee.toString();
        masterShareValue.value = r.baseData.profitSharingPercentage ?? 40.0;

        followerShareValue.value = 100 - masterShareValue.value;

        isAllowProfitShare.value = r.baseData.isAllowPs;

        if (r.baseData.followFeeType.id == 1) {
          feeTypeTab.value = 1;
        }
      },
    );
  }

  Future<void> _getGuideInfo() async {
    final res = await repo.getInfoCreateProfitSharing();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => createProfitSharingInfo.value = r.description,
    );

    final resMonthly = await repo.getInfoCreateMonthly();
    resMonthly.fold(
      (l) => errorSnackbar(l),
      (r) => createMonthlyInfo.value = r.description,
    );
  }

  Future<void> _getPublicFile() async {
    final res = await repo.getPublicFile();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => tncSocialTrade.value = r.tncSocialTrade,
    );
  }

  Future<void> onTapTerm() async {
    Get.to(
      () => TncPdfView(
        title: 't&c.socialTrade2'.tr,
        subtitle: 't&c.socialTrade2'.tr,
        url: tncSocialTrade.value,
      ),
    );
  }

  void validateFeeTypeForm() {
    canSubmit.value = formKeyFollowFee.currentState?.validate() ?? false;
  }

  Future<void> updateFee() async {
    if (feeTypeTab.value == 0 && isAllowProfitShare.isFalse) {
      return;
    }

    double? profitSharingValue;
    int followFeeTypeId = 1;

    // if profit sharing
    if (feeTypeTab.value == 0) {
      profitSharingValue = masterShareValue.value;
      followFeeTypeId = 2;
    }

    isLoading.value = true;
    final res = await repo.updateMasterFee(
      masterId: idMaster,
      followerCharge: followerCharge.text,
      followFeeTypeId: followFeeTypeId,
      profitSharingPercentage: profitSharingValue,
    );
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        Get.back();
        successSnackbar('message.updateSuccess'.tr);
        Utils.isControllerRegisteredThen<MasterDetailController>(
          (ctrl) => ctrl.getData(),
        );
      },
    );
  }
}
