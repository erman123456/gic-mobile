import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_repository.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/following_list_entity.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class FollowingListController extends GetxController {
  final followList = <FollowingListEntity>[].obs;
  final followDetail = Rxn<FollowingListEntity>();
  final isLoading = false.obs;

  final ISocialTradeRepository repo;

  FollowingListController(this.repo);

  @override
  void onInit() {
    getList();

    AnalyticsHandler.logEvent(name: 'trc_gic_social_trade_master_followed');

    super.onInit();
  }

  Future<void> getList() async {
    isLoading.value = true;
    final res = await repo.getFollowingList();
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => followList.value = r,
    );
  }

  Future<void> followingDetail(FollowingListEntity item) async {
    followDetail.value = item;
    await Get.toNamed(SocialTradeRoutes.followingDetail());
    await getList();
    followDetail.value = followList.firstWhere((e) => e.id == item.id);
  }
}
