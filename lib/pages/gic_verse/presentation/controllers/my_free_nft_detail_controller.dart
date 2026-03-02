import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/data/gic_verse_repository.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_free_nft_entity.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class MyFreeNftDetailController extends GetxController {
  late String idMyNft;
  final detailNft = Rxn<MyFreeNftEntity>();

  final IGicVerseRepository repo;

  MyFreeNftDetailController(this.repo);

  @override
  void onInit() {
    idMyNft = GicVerseRoutes.getIdMyNft();

    if (idMyNft.isEmpty) {
      Get.back();
      return;
    }

    getDetailData();

    super.onInit();
  }

  Future<void> getDetailData() async {
    final res = await repo.getMyFreeNftDetail(idNft: idMyNft);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => detailNft.value = r,
    );
  }
}
