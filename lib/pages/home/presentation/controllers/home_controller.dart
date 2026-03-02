import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/forex_calendar/domain/entity/forex_calendar_entity.dart';
import 'package:gic_mobile/pages/home/data/home_repository.dart';
import 'package:gic_mobile/pages/home/domain/entity/call_to_action_entity.dart';
import 'package:gic_mobile/pages/home/domain/entity/promo_banner_entity.dart';
import 'package:gic_mobile/pages/home/domain/entity/slide_entity.dart';
import 'package:gic_mobile/pages/home/presentation/views/dialog_gic_other_service.dart';
import 'package:gic_mobile/pages/home/presentation/views/popup/popup_view.dart';
import 'package:gic_mobile/pages/home/presentation/views/promo_gic_trade_detail.dart';
import 'package:gic_mobile/pages/main/presentation/controllers/main_controllers.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_detail_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_list_entity.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/api/api_status.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_webview.dart';
import 'package:gic_mobile/shared/widget/slide_indicator.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:onboarding_overlay/onboarding_overlay.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class HomeController extends GetxController {
  final authToken = Get.find<AuthTokenService>();

  final refreshCtrl = RefreshController(initialRefresh: false);

  final getBalanceStatus = ApiStatus.initialized.obs;
  final assetsApproximate = Rxn<double>();
  final traderAffiliateLastWeek = '0'.obs;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  // ----- signal
  final listSignalProvider = <ProviderDetailEntity>[].obs;

  // ----- social trade
  final listMaster = <MasterListItemEntity>[].obs;

  // ----- news
  int newsPage = 1;
  bool isNewsLastList = false;
  final RxList<SlideItem> listNews = <SlideItem>[].obs;


  // Promo detail
  final promoImagePath = ''.obs;
  final promoTitle = ''.obs;
  final promoDescription = ''.obs;

  // ----- onboarding overlay
  final GlobalKey<OnboardingState> onboardingKey = GlobalKey<OnboardingState>();
  final onboardingCurrentIndex = 0.obs;
  final fcGicTrade = FocusNode();
  final fcGicSocialTrade = FocusNode();
  final fcGicSignal = FocusNode();
  final fcGicAcademy = FocusNode();
  final fcGicVerse = FocusNode();
  final fcGicBridge = FocusNode();
  final fcGicAffiliate = FocusNode();

  // final fcGicAffiliate = FocusNode();

  // ----- Call To Action
  final isLoadingCta = true.obs;
  final listCta = RxList<CallToActionEntity>();
  final ctaSlideCtrl = PageController();
  final currCtaSlide = 0.obs;

  final box = Hive.box('gic');

  late RefreshControllerHelper<PromoBannerItem> promoBannerHelper =
      RefreshControllerHelper<PromoBannerItem>(
    loadList: (page) => homeRepo.getPromoBanner(page: page, limit: 5),
  );

  late RefreshControllerHelper<SlideItem> webinarHelper =
      RefreshControllerHelper<SlideItem>(
    loadList: (page) => homeRepo.getWebinar(page: page),
    onLoadError: () => errorSnackbar("Can't get webinar"),
  );

  final IHomeRepository homeRepo;

  HomeController({required this.homeRepo});

  @override
  void onInit() {
    authToken.isAuthenticated.listen((_) async {
      await Utils.delay(seconds: 2);
      // di function sudah ada di cek lagi login atau enggak. tengok aja
      updateBalance();
      updateAffiliatePercentage();
    });

    if (authToken.isAuthenticated.isTrue) {
      sendAppVersion();
    }

    loadContent();

    showOnboarding();
    getPopUpInfo();
    super.onInit();
  }

  late RefreshControllerHelper<ForexCalendarEntity> forexCalendarHelper =
      RefreshControllerHelper<ForexCalendarEntity>(
    initialRefresh: false,
    loadList: (page) => homeRepo.getForexCalendarList(page: page, limit: 5),
  );

  void resetController() {
    loadContent();
  }

  Future<void> loadContent() async {
    listMaster.value = [];

    newsPage = 1;
    listNews.value = [];

    await Get.find<MainController>().updateNotification();
    forexCalendarHelper.refresh();
    await updateBalance();
    await updateAffiliatePercentage();
    await getNews();
    promoBannerHelper.refresh();
    webinarHelper.refresh();
    await getMasterList();
    await getProviderList();
    await getCallToAction();

    refreshCtrl.refreshCompleted();
  }

  Future<void> sendAppVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    String currentVersion = packageInfo.version;

    await homeRepo.sendAppVersion(appVersion: currentVersion);
  }

  Future<void> getPopUpInfo() async {
    final now = DateTime.now();
    final setDate = '${now.year}${now.month}${now.day}';

    // storage.remove(PrefKey.popUpDay);

    if (box.get(PrefKey.popUpDay) != setDate) {
      final res = await homeRepo.getPointInfos();

      res.fold(
        (l) => errorSnackbar(l),
        (r) async {
          if (r.isNotEmpty) {
            await Utils.delay(seconds: 1);
            while (Get.currentRoute != Routes.main ||
                (onboardingKey.currentState?.controller.isVisible ?? true)) {
              await Utils.delay(seconds: 1);
            }

            box.put(PrefKey.popUpDay, setDate);

            Get.dialog(
              barrierDismissible: false,
              PopUpView(popupList: RxList(r)),
            );
          }
        },
      );
    }
  }

  OnboardingStep _overlayStep({
    required FocusNode focusNode,
    required String titleText,
    required String bodyText,
  }) {
    return OnboardingStep(
      focusNode: focusNode,
      titleText: titleText,
      bodyText: bodyText,
      titleTextStyle: GicTextStyle.body5,
      bodyTextStyle: GicTextStyle.caption1,
      stepBuilder: (ctx, renderInfo) {
        Widget btnNext({required String label, VoidCallback? onTap}) {
          return ElevatedButton(
            style: Theme.of(ctx).elevatedButtonTheme.style?.copyWith(
                  padding: MaterialStateProperty.all<EdgeInsets>(
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  ),
                  visualDensity: VisualDensity.compact,
                ),
            onPressed: onTap,
            child: Text(
              label,
              style: GicTextStyle.button1.copyWith(color: Colors.white),
            ),
          );
        }

        return Card(
          elevation: 4,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    renderInfo.titleText,
                    style: renderInfo.titleStyle,
                    maxLines: 2,
                  ).flexible(),
                  Obx(
                    () => Visibility(
                      visible:
                          onboardingCurrentIndex.value != (getOnboardingStep().length - 1),
                      child: Text(
                        'btnSkip'.tr,
                        style: GicTextStyle.button1
                            .copyWith(color: GicColors.orange1),
                      )
                          .padding(horizontal: 12, vertical: 4)
                          .ripple()
                          .gestures(onTap: renderInfo.close),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(renderInfo.bodyText, style: renderInfo.bodyStyle),
              const SizedBox(height: 16),
              Obx(
                () => Row(
                  children: [
                    SlideIndicator(
                      mainAxisSize: MainAxisSize.min,
                      itemCount: getOnboardingStep().length,
                      active: onboardingCurrentIndex.value,
                    ),
                    const Spacer(),
                    btnNext(
                      label: 'btnNext'.tr,
                      onTap: renderInfo.nextStep,
                    ),
                  ],
                ),
              ),
            ],
          ).paddingSymmetric(horizontal: 8, vertical: 4),
        );
      },
    );
  }

  List<OnboardingStep> getOnboardingStep() => [
        _overlayStep(
          focusNode: fcGicTrade,
          titleText: 'overlay.home.gicTrade.title'.tr,
          bodyText: 'overlay.home.gicTrade.body'.tr,
        ),
        _overlayStep(
          focusNode: fcGicSocialTrade,
          titleText: 'overlay.home.gicSocialTrade.title'.tr,
          bodyText: 'overlay.home.gicSocialTrade.body'.tr,
        ),
        _overlayStep(
          focusNode: fcGicSignal,
          titleText: 'overlay.home.gicSignal.title'.tr,
          bodyText: 'overlay.home.gicSignal.body'.tr,
        ),
        _overlayStep(
          focusNode: fcGicAcademy,
          titleText: 'overlay.home.gicAcademy.title'.tr,
          bodyText: 'overlay.home.gicAcademy.body'.tr,
        ),
        _overlayStep(
          focusNode: fcGicAffiliate,
          titleText: 'overlay.home.gicAffiliate.title'.tr,
          bodyText: 'overlay.home.gicAffiliate.body'.tr,
        ),
        _overlayStep(
          focusNode: fcGicVerse,
          titleText: 'overlay.home.gicVerse.title'.tr,
          bodyText: 'overlay.home.gicVerse.body'.tr,
        ),
        _overlayStep(
          focusNode: fcGicBridge,
          titleText: 'overlay.home.gicBridge.title'.tr,
          bodyText: 'overlay.home.gicBridge.body'.tr,
        ),
      ];

  /// context need from build function that have Onboarding widget on parent tree
  Future<void> showOnboarding() async {
    final isOnboardingOverlayDone =
        box.get(PrefKey.isOnboardingOverlayDone) ?? false;

    if (!isOnboardingOverlayDone) {
      while (Get.currentRoute != Routes.main ||
          scaffoldKey.currentContext == null) {
        await Utils.delay(seconds: 1);
      }

      Onboarding.of(scaffoldKey.currentContext!)?.show();
    }
  }

  Future<void> onOnboardingEnd() async {
    await box.put(PrefKey.isOnboardingOverlayDone, true);
  }

  Future<void> updateBalance() async {
    assetsApproximate.value = null;

    if (authToken.isAuthenticated.value && UserInfoUtils().isEmailVerified) {
      getBalanceStatus.value = ApiStatus.loading;
      final balanceRes = await homeRepo.getBalance();

      balanceRes.fold(
        (l) {
          getBalanceStatus.value = ApiStatus.error;
        },
        (r) {
          assetsApproximate.value = r.totalIdrEstimation.toDouble();
          getBalanceStatus.value = ApiStatus.success;
        },
      );
    } else {
      assetsApproximate.value = 0;
    }
  }

  Future<void> getNews() async {
    final res = await homeRepo.getDailyAnalysis(page: newsPage, limit: 5);
    res.fold(
      (l) => errorSnackbar("Can't get news"),
      (r) {
        if (r.isEmpty) {
          isNewsLastList = true;
        } else {
          listNews.addAll(r);
          newsPage++;
        }
      },
    );
  }

  Future<void> getPromoBannerDetail(int id) async {
    final res = await homeRepo.getPromoBannerDetail(id: id);
    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        promoImagePath.value = r.imagePath;
        promoTitle.value = r.title;
        promoDescription.value = r.description;

        // AppsFlyerConfig.logEvent('content_view', {
        //   'content_name': 'Title: ' + promoTitle.value,
        //   'content_type': 'promo_view_detail',
        // });
      },
    );

    Get.to(() => const PromoGicTradeDetail());
  }

  Future<void> getCallToAction() async {
    isLoadingCta.value = true;
    final res = await homeRepo.getCallToAction();
    isLoadingCta.value = false;

    res.fold(
      (l) => null,
      (r) => listCta.value = r,
    );
  }

  Future<void> goToAllNews() async {
    AcademyRoutes.goToShowMorePost(
      slug: 'news',
      title: 'academy.latestNews'.tr,
    );
  }

  Future<void> updateAffiliatePercentage() async {
    if (authToken.isAuthenticated.value) {
      final balanceRes = await homeRepo.traderAffiliatePercentage();
      balanceRes.fold((l) {
        errorSnackbar('Error getting balance');
      }, (r) {
        traderAffiliateLastWeek.value = r.lastWeek.toString();
      });
    } else {
      traderAffiliateLastWeek.value = '0';
    }
  }

  Future<void> getProviderList() async {
    final res = await homeRepo.getProviderList(page: 1, limit: 5);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => listSignalProvider.value = r,
    );
  }

  Future<void> getMasterList() async {
    final res = await homeRepo.getMasterList(limit: 7);

    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      listMaster.value = r.records;
    });
  }

  void goToNamedOrLogin(String routes) {
    if (!authToken.isAuthenticated.value) {
      Get.toNamed(Routes.login);
    } else {
      Get.toNamed(routes);
    }
  }

  Future<void> showMoreService() async {
    Get.dialog(const DialogGicOtherService());
  }

  Future<void> onWebinarTap(int id) async {
    AcademyRoutes.goToWebinarActivitiesDetail(webinarId: id.toString());
  }

  Future<void> unimplementedService() async {
    errorSnackbar('Coming Soon'.tr);
  }

  Future<void> onCallToActionTap(CallToActionEntity cta) async {
    if (GetUtils.isURL(cta.urlLink)) {
      return await Get.to(
        () => DefaultWebview(
          title: cta.title,
          url: cta.urlLink,
          isJavascriptUnrestricted: true,
        ),
      );
    }

    if (cta.urlLink.contains('routes://')) {
      final page = cta.urlLink.replaceAll('routes://', '');

      if (cta.isNeedLogin) {
        final isLoggedIn = Get.find<AuthTokenService>().isAuthenticated.value;
        if (!isLoggedIn) {
          errorSnackbar('error.needLogin'.tr);
          return;
        }
      }

      Get.toNamed(page);
    }
  }
}
