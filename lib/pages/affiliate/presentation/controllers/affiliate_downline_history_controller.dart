import 'package:get/get.dart';
import 'package:gic_mobile/pages/affiliate/data/affiliate_repository.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_history_entity.dart';
import 'package:gic_mobile/routes/route_group/affiliate_routes.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/utils.dart';

class AffiliateDownlineHistoryController extends GetxController {
  final downlineEmail = Rxn<String>();
  final downlineLevel = Rxn<String>();
  final downlineBonus = Rxn<String>();

  late RefreshControllerHelper<GicTradeHistoryItemEntity> historyRefresh =
      RefreshControllerHelper<GicTradeHistoryItemEntity>(
    loadList: (page) async {
      // nunggu dapat account number tiap 1 detik
      while (downlineEmail.value?.isEmpty ?? true) {
        await Utils.delay();
      }

      return repo.getDownlineHistory(
        email: downlineEmail.value ?? '',
        page: page,
        limit: 10,
      );
    },
  );

  final IAffiliateRepository repo;

  AffiliateDownlineHistoryController(this.repo);

  @override
  void onInit() {
    downlineEmail.value = AffiliateRoutes.getArgEmail();
    downlineLevel.value = AffiliateRoutes.getArgLevel();
    downlineBonus.value = AffiliateRoutes.getArgBonus();

    // historyRefresh.refresh();

    super.onInit();
  }
}
