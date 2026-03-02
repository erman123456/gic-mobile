import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/data/gic_verse_repository.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/month_selection_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_claim_all_entity.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ClaimAllRewardController extends GetxController {
  final selectedPeriod = Rxn<MonthSelectionEntity>();
  final periodList = RxList<MonthSelectionEntity>();

  final myNftClaimAll = Rxn<MyNftClaimAllEntity>();

  final isFirstLoading = true.obs;
  final isLoadingRewards = false.obs;
  final isLoadingClaim = false.obs;

  final IGicVerseRepository repo;

  ClaimAllRewardController(this.repo);

  @override
  void onInit() {
    getPeriod();

    super.onInit();
  }

  Future<void> getPeriod() async {
    final res = await repo.getMonthSelection();
    isFirstLoading.value = false;
    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        // selectedPeriod.value = r.first;
        periodList.value = r;

        // getMyNftClaimAll();
      },
    );
  }

  Future<void> getMyNftClaimAll() async {
    isLoadingRewards.value = true;
    final res = await repo.getMyNftClaimAll(
      month: selectedPeriod.value!.month,
      year: selectedPeriod.value!.year,
    );
    isLoadingRewards.value = false;
    res.fold(
      (l) => errorSnackbar(l),
      (r) => myNftClaimAll.value = r,
    );
  }

  Future<void> batchChange({
    required MonthSelectionEntity currItem,
  }) async {
    if (selectedPeriod.value == currItem) {
      return;
    }
    selectedPeriod.value = currItem;
    getMyNftClaimAll();
  }

  Future<void> claimNow() async {
    AnalyticsHandler.logEvent(name: 'trc_gic_verse_my_nft_claim_all');

    isLoadingClaim.value = true;
    final res = await repo.myNftClaimAll(
      month: selectedPeriod.value!.month,
      year: selectedPeriod.value!.year,
    );
    res.fold(
      (l) => errorSnackbar(l),
      (r) => Get.off(
        () => TaskSuccessView(
          disableBackButton: true,
          appBarTitle: 'Claim',
          iconPath: Assets.panaIllustFinanceLeader,
          isPngImage: true,
          text1: 'gicVerse.transferNft.success.title'.tr,
          text2: 'label.profitClaimed'.tr,
          textButton: 'btnBackToGicVerse'.tr,
          onTapButton: () => Get.until(
            ModalRoute.withName(GicVerseRoutes.main),
          ),
        ),
      ),
    );
    isLoadingClaim.value = false;
  }
}
