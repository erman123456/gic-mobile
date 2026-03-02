import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/gic_verse/data/gic_verse_repository.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/nft_store_controller.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/utils.dart';

class GicVerseController extends GetxController {
  final isBtnNavBarActive = false.obs;
  final selectedTabIndex = 0.obs;
  final storeTabIndex = 0;
  final myNftTabIndex = 1;
  final moreTabIndex = 2;

  final tokenService = Get.find<AuthTokenService>();

  final IGicVerseRepository repo;

  GicVerseController(this.repo);

  @override
  void onInit() {
    AnalyticsHandler.logEvent(name: 'trc_gic_verse');

    super.onInit();
  }

  void changePage(int index) {
    if (index == moreTabIndex) {
      isBtnNavBarActive.value = !isBtnNavBarActive.value;
      return;
    }

    if (isBtnNavBarActive.isTrue) {
      isBtnNavBarActive.value = false;
    }

    if (index != selectedTabIndex.value) {
      if (index == myNftTabIndex) {
        if (tokenService.isAuthenticated.isFalse) {
          Get.toNamed(Routes.login)?.then((_) {
            if (tokenService.isAuthenticated.isTrue) {
              Utils.isControllerRegisteredThen<NftStoreController>(
                (ctrl) => ctrl.getUserDetail(),
              );
            }
          });
          return;
        }

        AnalyticsHandler.logEvent(name: 'trc_gic_verse_my_nft');
      }

      selectedTabIndex.value = index;
    }
  }
}
