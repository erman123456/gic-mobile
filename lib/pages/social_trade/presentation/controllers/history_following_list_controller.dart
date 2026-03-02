import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_repository.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/history_following_list_entity.dart';

class HistoryFollowingListController extends GetxController {
  final historyFollowList = <HistoryFollowingListEntity>[].obs;
  final isLoading = false.obs;

  final ISocialTradeRepository repo;

  HistoryFollowingListController(this.repo);

  @override
  void onInit() {
    getHistoryFollowList();
    super.onInit();
  }

  Future<void> getHistoryFollowList() async {
    isLoading.value = true;
    final res = await repo.getHistoryFollowingList();
    isLoading.toggle();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => historyFollowList.value = r,
    );
  }
}
