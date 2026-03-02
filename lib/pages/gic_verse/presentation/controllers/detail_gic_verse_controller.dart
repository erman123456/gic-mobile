import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/account_detail_entity.dart';
import 'package:gic_mobile/pages/gic_verse/data/gic_verse_repository.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/market_status_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/nft_rarity_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/nft_store_entity.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/routes/route_group/kyc_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class DetailGicVerseController extends GetxController {
  final mmId = ''.obs;
  final idBatch = ''.obs;

  final detailData = Rxn<NftStoreEntity>();
  final marketAnotherNft = <NftStoreEntity>[].obs;
  final nftRarity = <NftRarityEntity>[].obs;

  final marketStatus = Rxn<MarketStatusEntity>();

  final mmDetail = Rxn<AccountDetailEntity>();

  final IGicVerseRepository repo;

  DetailGicVerseController(this.repo);

  @override
  void onInit() {
    mmId.value = GicVerseRoutes.getMmId();
    idBatch.value = GicVerseRoutes.getIdBatch();

    if (mmId.isEmpty || idBatch.isEmpty) {
      Get.back();
      errorSnackbar('Parameter not satisfied');
      return;
    }

    getMarketStatus();

    getDetail();
    getMmDetailData();

    getRarity();
    getAnotherNfts();

    AnalyticsHandler.logEvent(name: 'trc_gic_verse_detail_nft');

    super.onInit();
  }

  Future<void> getMarketStatus() async {
    final res = await repo.getMarketStatus();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => marketStatus.value = r,
    );
  }

  Future<void> getRarity() async {
    final res = await repo.getRarity();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => nftRarity.value = r,
    );
  }

  Future<void> getDetailCategory(String mmIdInitial) async {
    detailData.value = null;
    mmId.value = mmIdInitial;
    getDetail();
  }

  Future<void> getDetail() async {
    final res = await repo.getMarketDetailNft(
      mmId: mmId.value,
      batchId: idBatch.value,
    );

    res.fold(
      (l) => errorSnackbar(l),
      (r) => detailData.value = r,
    );
  }

  Future<void> getAnotherNfts() async {
    final res = await repo.getMarketAnotherNft(
      mmId: mmId.value,
      batchId: idBatch.value,
    );

    res.fold(
      (l) => errorSnackbar(l),
      (r) => marketAnotherNft.value = r,
    );
  }

  Future<void> getMmDetailData() async {
    final res = await repo.getMmDetail(accountNumber: mmId.value);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => mmDetail.value = r,
    );
  }

  Future<void> buyNft({required int idMm}) async {
    if (Get.find<AuthTokenService>().isAuthenticated.isFalse) {
      Get.toNamed(Routes.login);
      return;
    }

    if (!UserInfoUtils().isOtpVerified) {
      Get.toNamed(Routes.otpVerification);
      return;
    }

    if (UserInfoUtils().kycStatus == 2) {
      GicVerseRoutes.goToPayment(mmId: '$idMm');
      return;
    }

    KycRoutes.goToMain();
  }
}
