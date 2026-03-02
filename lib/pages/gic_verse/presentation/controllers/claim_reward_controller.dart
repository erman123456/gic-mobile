import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/data/gic_verse_repository.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/claim_gas_fee_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/my_nft_detail_controller.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ClaimRewardController extends GetxController {
  late String idMyNft;
  late int year;
  late int month;

  final isSpecialClaim = Rxn<bool>();

  final guideInfo = Rxn<String>();
  final detailNft = Rxn<MyNftEntity>();

  final gasFee = Rxn<ClaimGasFeeEntity>();

  final isLoadingClaimProfit = false.obs;

  final IGicVerseRepository repo;

  ClaimRewardController(this.repo);

  @override
  void onInit() {
    idMyNft = GicVerseRoutes.getIdMyNft();
    year = GicVerseRoutes.getYear();
    month = GicVerseRoutes.getMonth();

    isSpecialClaim.value = GicVerseRoutes.getIsSpecialClaim();

    if (idMyNft.isEmpty ||
        year == -1 ||
        month == -1 ||
        isSpecialClaim.value == null) {
      Get.back();
      return;
    }

    getClaimInfo();
    getNftDetail(idNft: idMyNft);

    super.onInit();
  }

  Future<void> getGasFee() async {
    Either<String?, ClaimGasFeeEntity> res;

    if (isSpecialClaim.isTrue ?? false) {
      final batchId = detailNft.value?.batch.id.toString();
      if (batchId == null) {
        errorSnackbar('Error Batch ID');
        return;
      }

      res = await repo.getGasFeeClaimSpecial(
        idNft: idMyNft,
        batchId: batchId,
        year: year,
        month: month,
      );
    } else {
      res = await repo.getGasFeeClaimProfit(
        idNft: idMyNft,
        year: year,
        month: month,
      );
    }

    res.fold(
      (l) => errorSnackbar(l),
      (r) => gasFee.value = r,
    );
  }

  Future<void> getClaimInfo() async {
    final res = await repo.getClaimInfo();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => guideInfo.value = r.description,
    );
  }

  Future<void> getNftDetail({required String idNft}) async {
    final res = await repo.getMyNftDetail(idNft: idNft);
    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        detailNft.value = r;
        getGasFee();
      },
    );
  }

  Future<void> claimProfit() async {
    final batchId = detailNft.value?.batch.id;
    if (batchId == null) {
      errorSnackbar('Error Batch ID');
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_verse_my_nft_claim');

    isLoadingClaimProfit.value = true;
    Either<String?, void> res;

    if (isSpecialClaim.isTrue ?? false) {
      // special / legendary nft
      res = await repo.claimsMyNftSpecial(
        idNft: idMyNft,
        batchId: batchId,
        year: year,
        month: month,
      );
    } else {
      res = await repo.claimsMyNftProfit(
        idNft: idMyNft,
        year: year,
        month: month,
      );
    }
    isLoadingClaimProfit.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        final successWidget = TaskSuccessView(
          appBarTitle: 'Claim',
          iconPath: Assets.panaIllustFinanceLeader,
          isPngImage: true,
          text1: 'Thank You !',
          text2: 'Profit Claimed.',
          textButton: 'Back To GIC Verse',
          onTapButton: () {
            Get.back();
            Utils.isControllerRegisteredThen<MyNftDetailController>(
              (ctrl) {
                if (isSpecialClaim.isTrue ?? false) {
                  ctrl.specialClaimItems.clear();
                  ctrl.getSpecialClaims(
                    idNft: idMyNft,
                    year: year,
                  );
                } else {
                  ctrl.profitClaimItems.clear();
                  ctrl.getProfitClaims(
                    idNft: idMyNft,
                    year: year,
                  );
                }
              },
            );
          },
        );

        Get.off(() => successWidget);
      },
    );
  }
}
