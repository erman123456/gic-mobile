import 'package:get/get.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/gic_verse/data/gic_verse_repository.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/batch_detail_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/market_status_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/nft_store_entity.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class NftStoreController extends GetxController {
  final tokenService = Get.find<AuthTokenService>();

  final userImageUrl = Rxn<String>();
  final userName = Rxn<String>();
  final gictBalance = Rxn<double>();

  final isLoadingSession = false.obs;
  final batchList = RxList<ItemEntity>();
  final selectedSessionIndex = 0.obs;

  final marketStatus = Rxn<MarketStatusEntity>();

  final batchDetail = Rxn<BatchDetailEntity>();

  late RefreshControllerHelper<NftStoreEntity> nftStoreListHelper =
      RefreshControllerHelper<NftStoreEntity>(
    initialRefresh: false,
    loadList: (page) async {
      while (batchList.isEmpty) {
        await Utils.delay();
      }

      return repo.getMarketSessionNft(
        batchId: batchList[selectedSessionIndex.value].id.toString(),
        page: page,
        limit: 8,
      );
    },
  );

  final IGicVerseRepository repo;

  NftStoreController(this.repo);

  @override
  void onInit() {
    tokenService.onAuthenticated(() {
      getUserDetail();
      // untuk generate address misalnya belum di generate
      repo.getAddressWgict();
    });

    getBatches();
    getMarketStatus();

    super.onInit();
  }

  Future<void> getMarketStatus() async {
    final res = await repo.getMarketStatus();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => marketStatus.value = r,
    );
  }

  void changeMonth(int index) {
    if (index != selectedSessionIndex.value) {
      selectedSessionIndex.value = index;
      nftStoreListHelper.requestRefresh();
      getBatchesDetail(
        batchId: batchList[selectedSessionIndex.value].id.toString(),
      );
    }
  }

  Future<void> getUserDetail() async {
    userImageUrl.value = UserInfoUtils().image;
    userName.value = UserInfoUtils().fullName;

    final res = await repo.getUserBalance();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => gictBalance.value = r.gicGict.toDouble(),
    );
  }

  Future<void> getBatches() async {
    isLoadingSession.value = true;
    final res = await repo.getBatches();
    isLoadingSession.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        batchList.value = r;

        // first load gara-gara initial refresh = false
        nftStoreListHelper.refresh();

        getBatchesDetail(
          batchId: batchList[selectedSessionIndex.value].id.toString(),
        );
      },
    );
  }

  Future<void> getBatchesDetail({required String batchId}) async {
    final res = await repo.getBatchesDetail(batchId: batchId);

    res.fold(
      (l) => errorSnackbar(l),
      (r) => batchDetail.value = r,
    );
  }
}
