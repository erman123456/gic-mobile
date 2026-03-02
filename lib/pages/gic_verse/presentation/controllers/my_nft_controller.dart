import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/data/gic_verse_repository.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_entity.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';

class MyNftController extends GetxController {
  final myNftCounts = Rxn<int>();

  late RefreshControllerHelper<MyNftEntity> myNftListHelper =
      RefreshControllerHelper<MyNftEntity>(
    onRefresh: () => myNftCounts.value = null,
    loadList: (page) async {
      final res = await repo.getMyNfts(
        page: page,
        limit: 10,
      );

      if (myNftCounts.value == null) {
        res.fold(
          (l) => null,
          (r) => myNftCounts.value = r.metadata?.total,
        );
      }

      return res.map((r) => r.records);
    },
  );

  final IGicVerseRepository repo;

  MyNftController(this.repo);
}
