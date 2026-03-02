import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/data/gic_verse_repository.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_free_nft_entity.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';

class MyFreeNftController extends GetxController {
  final myFreeNftCounts = Rxn<int>();

  late RefreshControllerHelper<MyFreeNftEntity> myFreeNftListHelper =
      RefreshControllerHelper<MyFreeNftEntity>(
    onRefresh: () => myFreeNftCounts.value = null,
    loadList: (page) async {
      final res = await repo.getMyFreeNfts(
        page: page,
        limit: 10,
      );

      if (myFreeNftCounts.value == null) {
        res.fold(
          (l) => null,
          (r) => myFreeNftCounts.value = r.metadata?.total,
        );
      }

      return res.map((r) => r.records);
    },
  );

  final IGicVerseRepository repo;

  MyFreeNftController(this.repo);
}
