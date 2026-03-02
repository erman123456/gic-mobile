import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/pages/main/presentation/controllers/main_controllers.dart';
import 'package:gic_mobile/pages/notification/presentation/controllers/notification_controller.dart';
import 'package:gic_mobile/pages/profile/data/repo/profile_repository.dart';
import 'package:gic_mobile/pages/profile/data/repo/support_repository.dart';
import 'package:gic_mobile/pages/wallet/presentation/controllers/wallet_controller.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/services/language_service.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class ProfileController extends GetxController {
  final accountRefreshCtrl = RefreshController();

  final image = ''.obs;
  final email = ''.obs;
  final memberStatusId = 0.obs;
  final memberStatus = ''.obs;

  final whatsappLink = ''.obs;

  final isLoading = false.obs;

  final appVersion = ''.obs;

  final photoPath = ''.obs;

  final isLoadingLogout = false.obs;

  final IProfileRepository profileRepo;
  final ISupportRepository supportRepo;

  ProfileController({
    required this.profileRepo,
    required this.supportRepo,
  });

  @override
  void onInit() {
    Get.find<AuthTokenService>().onAuthenticated(() => getDataUserInfo());

    getAppVersion();
    getLiveChatLink();

    super.onInit();
  }

  Future<void> getAppVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    appVersion.value = packageInfo.version;
  }

  Future<void> getLiveChatLink() async {
    final getSupportData = await supportRepo.getProfileSupport();
    getSupportData.fold(
      (l) => errorSnackbar(l),
      (r) => whatsappLink.value = r.whatsapp,
    );
  }

  void photoPathClear() {
    photoPath.value = '';
  }

// api implement
  Future<void> getDataUserInfo() async {
    isLoading.value = true;
    await UserInfoUtils().updateLocalUserInfo();
    final getUserInfo = await profileRepo.getUserInfo();
    isLoading.value = false;

    accountRefreshCtrl.refreshCompleted();

    getUserInfo.fold((l) {
      errorSnackbar('Error getting balance');
    }, (r) {
      image.value = r.image;
      email.value = r.email;
      memberStatusId.value = r.memberStatusId;
      memberStatus.value = r.memberStatus;
    });
  }

  Future<void> changePhotoProfileSave() async {
    Get.back();
    if (photoPath.value == '') {
      errorSnackbar('profile.validateImage'.tr);
    } else {
      isLoading.value = true;
      final res = await profileRepo.changePhotoProfile(
        photoPath: photoPath.value,
      );
      isLoading.value = false;

      res.fold((l) {
        errorSnackbar(l);
        // Get.back();
      }, (r) {
        successSnackbar('profile.uploadImageSuccess'.tr);
        getDataUserInfo();
      });
    }
  }

  Future<void> onTapRate() async {
    // openUrl(
    //     'https://play.google.com/store/apps/details?id=com.gicindonesia.mobile');

    // if (await InAppReview.instance.isAvailable()) {
    //   InAppReview.instance.requestReview();
    // }

    InAppReview.instance.openStoreListing(appStoreId: '1590171366');
  }

  Future<void> onTapLogOut() async {
    showConfirmationReversedDialog(
      title: 'Logout?',
      bodyText: 'dialog.logoutConfirmation'.tr,
      barrierDismissible: false,
      isLoadingConfirm: isLoadingLogout,
      onTapConfirm: () => doLogout(),
    );
  }

  Future<void> doLogout() async {
    AnalyticsHandler.logEvent(name: 'trc_logout');
    final box = Hive.box('gic');
    isLoadingLogout.value = true;
    await profileRepo.logout(
      firebaseToken: box.get(PrefKey.deviceToken) ?? '-',
      oneSignalPlayerId: box.get(PrefKey.oneSignalPlayerId) ?? '-',
    );
    isLoadingLogout.value = false;

    if (box.get(PrefKey.deviceToken) != null) {
      box.delete(PrefKey.deviceToken);
    }

    Get.find<LanguageService>().setToDefault();
    // getBackToMain(thenToHome: true);

    final tokenService = Get.find<AuthTokenService>();
    await tokenService.clearToken();

    UserInfoUtils().clearLocalUserInfo();

    Utils.isControllerRegisteredThen<MainController>(
      (ctrl) => ctrl.resetController(),
    );
    Utils.isControllerRegisteredThen<HomeController>(
      (ctrl) => ctrl.resetController(),
    );
    Utils.isControllerRegisteredThen<WalletController>(
      (ctrl) => ctrl.resetController(),
    );
    Utils.isControllerRegisteredThen<NotificationController>(
      (ctrl) => ctrl.resetController(),
    );
  }

  Future<void> changeImageByGallery() async {
    await showSelectImageOptionBottomSheetCard(
      onResult: (result) {
        if (result != null) {
          photoPath.value = result;
        }
      },
    );
  }
}
