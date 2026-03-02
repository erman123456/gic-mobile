import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/config/lifecycle_event_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';

class MainController extends GetxController {
  final selectedIndex = 0.obs;
  DateTime? _lastBackPressTime;

  final notificationIsActive = false.obs;

  @override
  void onInit() {
    PinHandler().onAppResumed();

    updateNotification();

    super.onInit();
  }

  void resetController() {
    selectedIndex.value = 0;
    notificationIsActive.value = false;
  }

  bool canPop() {
    if (selectedIndex.value != 0) {
      goToHome();
      return false;
    }

    final now = DateTime.now();

    if (_lastBackPressTime == null ||
        now.difference(_lastBackPressTime!) > const Duration(seconds: 2)) {
      _lastBackPressTime = now;

      Fluttertoast.showToast(
        msg: 'dialog.backToExit'.tr,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: GicColors.black3,
        textColor: GicColors.white,
        fontSize: 16.0,
      );

      return false;
    }

    return true;
  }

  void changePage(int index) {
    if (index != selectedIndex.value) {
      if (index != 0 && index != 2) {
        final tokenService = Get.find<AuthTokenService>();

        if (!tokenService.isAuthenticated()) {
          Get.toNamed(Routes.login);
          return;
        }
      }

      selectedIndex.value = index;

      if (selectedIndex.value == 1) {
        AnalyticsHandler.logEvent(name: 'trc_wallet');
      }

      if (selectedIndex.value == 2) {
        AnalyticsHandler.logEvent(name: 'trc_notifikasi_pesan');
      }
    }
  }

  void goToHome() {
    changePage(0);
  }

  void goToWallet() {
    changePage(1);
    AnalyticsHandler.logEvent(name: 'trc_wallet');
  }

  void goToNotification() {
    changePage(2);
    AnalyticsHandler.logEvent(name: 'trc_notifikasi_pesan');
  }

  void goToProfile() {
    changePage(3);
  }

  Future<void> updateNotification() async {
    await UserInfoUtils().updateLocalUserInfo();
    notificationIsActive.value = UserInfoUtils().notificationCount > 0;
  }
}

const iconList = [
  Assets.lIconlyHome,
  Assets.lIconlyWallet,
  Assets.lIconlyProfile,
  Assets.lIconlySearch,
  Assets.lIconlyNotification,
  Assets.bIconlyHome,
  Assets.bIconlyWallet,
  Assets.bIconlyProfile,
];
