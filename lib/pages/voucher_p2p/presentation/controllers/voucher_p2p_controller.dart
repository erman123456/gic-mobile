import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/voucher_p2p/data/voucher_p2p_repository.dart';
import 'package:gic_mobile/pages/voucher_p2p/domain/entity/voucher_history_entity.dart';
import 'package:gic_mobile/pages/voucher_p2p/domain/entity/voucher_p2p_fail_entity.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class VoucherP2pController extends GetxController {
  final isLoading = false.obs;

  late RefreshControllerHelper<HistoryItem> historyHelper =
      RefreshControllerHelper<HistoryItem>(
    loadList: (page) => repo.getHistory(page: page),
  );

  final isLoadingHistory = false.obs;

  final redeemFormKey = GlobalKey<FormState>();
  final redeemCtrl = TextEditingController();
  final redeemErrorMessage = ''.obs;

  final IVoucherP2pRepository repo;

  VoucherP2pController(this.repo);


  Future<void> doRedeemVoucher() async {
    if (!(redeemFormKey.currentState?.validate() ?? false)) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_redeem_voucher_p2p');

    isLoading.value = true;
    final res = await repo.redeemVoucher(voucher: redeemCtrl.text);
    isLoading.value = false;

    res.fold(
      (l) {
        if (l != null) {
          final dataFail = VoucherP2pFailEntity.fromJson(
            Utils.stringToJson(l.dataFail),
          );

          redeemErrorMessage.value = dataFail.voucherCode?.first ?? '';
        }

        errorSnackbar(l?.message);
      },
      (r) {
        Get.to(
          () => TaskSuccessView(
            disableBackButton: true,
            appBarTitle: 'voucherP2p.success.title'.tr,
            iconPath: Assets.panaIllustStartupLife,
            isPngImage: true,
            text1: 'voucherP2p.success.title'.tr,
            text2: 'voucherP2p.success.body'.tr,
            textButton: 'error.404HomeBtn'.tr,
            onTapButton: () => Utils.getBackToMain(thenToProfile: true),
          ),
        );
      },
    );
  }
}
