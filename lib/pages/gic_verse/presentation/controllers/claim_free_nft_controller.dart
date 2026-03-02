import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/data/gic_verse_repository.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_free_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/claim_free_nft/success_view.dart';
import 'package:gic_mobile/pages/wallet/presentation/controllers/wallet_controller.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

import 'gic_verse_controller.dart';

class ClaimFreeNftController extends GetxController {
  final isLoadingData = false.obs;
  final isLoadingClaim = false.obs;

  final detailNft = Rxn<MyFreeNftEntity>();

  final IGicVerseRepository repo;

  ClaimFreeNftController(this.repo);

  @override
  void onInit() {
    getDetailNft();

    super.onInit();
  }

  Future<void> getDetailNft() async {
    isLoadingData.value = true;
    final res = await repo.getDetailClaimFreeNft();
    isLoadingData.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => detailNft.value = r,
    );
  }

  Future<void> claimNft() async {
    isLoadingClaim.value = true;
    final res = await repo.claimFreeNft();
    isLoadingClaim.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        detailNft.value = r;

        // to update btn claim Free NFT
        Utils.isControllerRegisteredThen<WalletController>(
          (ctrl) => ctrl.getBalance(),
        );

        Get.to(() => const SuccessView());
      },
    );
  }

  Future<void> downloadNft() async {
    Utils.openUrl(detailNft.value?.image ?? '');
  }

  Future<void> goToMyFreeNft() async {
    Utils.getBackToMain(thenToHome: true);

    GicVerseRoutes.goToMain();

    await Future.delayed(const Duration(milliseconds: 500));

    Utils.isControllerRegisteredThen<GicVerseController>(
      (ctrl) => ctrl.selectedTabIndex.value = ctrl.myNftTabIndex,
    );

    await Future.delayed(const Duration(milliseconds: 500));

    GicVerseRoutes.goToMyFreeNft();
  }
}
