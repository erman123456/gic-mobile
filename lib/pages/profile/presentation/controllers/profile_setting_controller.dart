import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/profile/data/repo/setting_repository.dart';
import 'package:gic_mobile/pages/profile/domain/entity/currency_selection_entity.dart';
import 'package:gic_mobile/pages/profile/domain/entity/language_selection_entity.dart';
import 'package:gic_mobile/routes/route_group/profile_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/services/language_service.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ProfileSettingController extends GetxController {
  final langService = Get.find<LanguageService>();

  final listLanguage = <LanguageSelectionEntity>[].obs;
  final languageSelected = ''.obs;

  final listCurrency = <CurrencySelectionEntity>[].obs;
  final currencySelected = ''.obs;

  final isSwitchNotification = true.obs;
  final isLoadingToggleNotification = true.obs;

  final ISettingRepository settingRepo;

  ProfileSettingController({required this.settingRepo});

  @override
  void onInit() {
    AnalyticsHandler.logEvent(name: 'trc_pengaturan');

    Get.find<AuthTokenService>().onAuthenticated(() {
      _getLanguageSelected();
      _getCurrencySelected();
      getNotificationStatus();
    });

    super.onInit();
  }

  Future<void> getNotificationStatus() async {
    isLoadingToggleNotification.value = true;
    final res = await settingRepo.getNotificationStatus();
    isLoadingToggleNotification.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => isSwitchNotification.value = r,
    );
  }

  Future<void> toggleNotificationStatus() async {
    isLoadingToggleNotification.value = true;
    final res = await settingRepo.toggleNotificationStatus();
    isLoadingToggleNotification.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => isSwitchNotification.value = r,
    );
  }

  Future<void> _getListLanguage() async {
    final res = await settingRepo.getListLanguage();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => listLanguage.value = r,
    );
  }

  Future<void> _getLanguageSelected() async {
    final res = await settingRepo.getLanguageSelected();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => languageSelected.value = r.name,
    );
  }

  Future<void> _getListCurrency() async {
    final res = await settingRepo.getListCurrency();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => listCurrency.value = r,
    );
  }

  Future<void> _getCurrencySelected() async {
    final res = await settingRepo.getCurrencySelected();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => currencySelected.value = r.iso,
    );
  }

  void switchingPushNotification() {
    AnalyticsHandler.logEvent(name: 'trc_pengaturan_notifikasi');

    toggleNotificationStatus();
  }

  void changeLocale(String localeId) {
    langService.changeLocale(localeId);
  }

  Future<void> onTapListSettingAccount() async {
    AnalyticsHandler.logEvent(name: 'trc_pengaturan_bank');
    await ProfileRoutes.goToListSettingAccount();
  }

  void onTapListLanguage(String language, String name) {
    AnalyticsHandler.logEvent(name: 'trc_pengaturan_bahasa');

    final langService = Get.find<LanguageService>();
    langService.changeLocale(language);

    languageSelected.value = name;
    settingRepo.changeLanguage(languageKey: language);

    Get.back();
  }

  void onTapListCurrency(int currencyId, String iso) {
    currencySelected.value = iso;
    settingRepo.changeCurrency(currencyId: currencyId);
    Get.back();
  }

  void onTapPushNotification() {
    ProfileRoutes.goToPushNotification();
  }

  void onTapSocialMediaLink() {
    ProfileRoutes.goToSosMedLink();
  }

  Future<void> onTapLanguage() async {
    await _getListLanguage();
    ProfileRoutes.goToLanguage();
  }

  Future<void> onTapCurrency() async {
    await _getListCurrency();
    ProfileRoutes.goToCurrency();
  }
}
