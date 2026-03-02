import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_repository.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/follower_list_entity.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class FollowerListController extends GetxController {
  late String? idMaster;

  final followList = <FollowerListEntity>[].obs;
  final isLoading = false.obs;

  final ISocialTradeRepository repo;

  FollowerListController(this.repo);

  @override
  void onInit() {
    idMaster = SocialTradeRoutes.getIdMaster();

    if (idMaster == null) {
      getFollowerListAll();
    } else {
      getFollowerList(idMaster!);
    }

    super.onInit();
  }

  Future<void> getFollowerListAll() async {
    isLoading.value = true;
    final res = await repo.getFollowerListAll();
    isLoading.toggle();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => followList.value = r,
    );
  }

  Future<void> getFollowerList(String idMaster) async {
    isLoading.value = true;
    final res = await repo.getFollowerList(idMaster: idMaster);
    isLoading.toggle();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => followList.value = r,
    );
  }
}
