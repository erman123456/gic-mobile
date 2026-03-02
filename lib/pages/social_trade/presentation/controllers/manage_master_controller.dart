import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_repository.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_account_entity.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ManageMasterController extends GetxController {
  final _userInfo = UserInfoUtils();
  final isShimmer = true.obs;

  final waitFormMaster = false.obs;

  final showDeleteButton = false.obs;

  final masterAccountList = <MasterAccountEntity>[].obs;

  final ISocialTradeRepository repo;

  ManageMasterController({required this.repo});

  @override
  void onInit() {
    isShimmer.value = true;
    getAccountsMaster();

    AnalyticsHandler.logEvent(name: 'trc_gic_social_trade_my_master');

    // getAccountsMaster();

    super.onInit();
  }

  Future<void> getAccountsMaster() async {
    final res = await repo.getAccountsManageMaster();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => masterAccountList.value = r,
    );
    isShimmer.value = false;
  }

  void onDeleteMaster(String idMaster) {
    SocialTradeRoutes.goToDeleteMaster(idMaster);
  }

  Future<void> onTapFormMaster() async {
    if (_userInfo.kycStatus == 2) {
      waitFormMaster.value = true;
      final a = await Get.toNamed(SocialTradeRoutes.createMaster());
      await Future.delayed(const Duration(milliseconds: 500));
      waitFormMaster.value = false;
      if (a != null) {
        getAccountsMaster();
        successSnackbar('reg.success.title'.tr);
      }
    } else {
      errorSnackbar('profile.inputKycFirst'.tr);
    }
  }

  void onTapBtnPopupManageAccount() {
    // Get.toNamed(Routes.gicTrade + Routes.addAccountGicTrade);
    GicTradeRoutes.goToAddAccount();
  }

  void onTapBtnPopupMenu() {
    // Get.toNamed(Routes.gicTrade + Routes.addAccountGicTrade);
    GicTradeRoutes.goToAddAccount();
  }
}
