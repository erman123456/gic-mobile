import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/signal/data/signal_repo.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_detail_entity.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/status_utils.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/dialog_confirmation.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ProviderDetailController extends GetxController {
  late String idProvider;

  final isLoading = false.obs;
  final isLoadingUnsubscribe = false.obs;

  final unsubscribeInfo = ''.obs;

  final detailData = Rxn<ProviderDetailEntity>();
  late RefreshControllerHelper<PostEntityItem> signalPostHelper =
      RefreshControllerHelper<PostEntityItem>(
    loadList: (page) => repo.getPostByProvider(
      idProvider: idProvider,
      page: page,
      limit: 10,
    ),
  );

  final ISignalRepository repo;

  ProviderDetailController(this.repo);

  @override
  void onInit() {
    idProvider = SignalRoutes.getIdProvider() ?? '';
    if (idProvider.isEmpty) {
      Get.back();
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_signal_digital_provider');

    refreshAllData();

    super.onInit();
  }

  void refreshAllData() {
    getUnsubInfo();
    getDetail();
  }

  Future<void> getUnsubInfo() async {
    final res =
        await repo.getInfoGuide(slugName: 'info-delete-provider-signal');
    res.fold(
      (l) => null,
      (r) => unsubscribeInfo.value = r.description,
    );
  }

  Future<void> getDetail() async {
    isLoading.value = true;
    final res = await repo.getProviderDetail(idProvider: idProvider);
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => detailData.value = r,
    );
  }

  Future<void> onTapSubscribe() async {
    final isLoggedIn = Get.find<AuthTokenService>().isAuthenticated;

    if (!isLoggedIn.value) {
      await Get.toNamed(Routes.login);
      getDetail();
      return;
    }

    if (UserInfoUtils().kycStatus != StatusUtil.approved) {
      errorSnackbar('gicTrade.kycNotVerified'.tr);
      return;
    }

    SignalRoutes.goToSubscribeProvider(
      idProvider,
    );
  }

  Future<void> onTapUnsubscribe() async {
    await Get.dialog(
      DialogConfirmation(
        titleText: 'signal.btnUnsubscribe'
            .trParams({'masterName': detailData.value?.name ?? ''}),
        subtitleText: unsubscribeInfo.value,
        onTapAccept: () async {
          AnalyticsHandler.logEvent(name: 'trc_gic_signal_unsubscribe');

          Get.back();
          await unsubscribeProvider(idProvider);
        },
      ),
    );
  }

  Future<void> unsubscribeProvider(String idProvider) async {
    isLoadingUnsubscribe.value = true;
    final res = await repo.unsubscribeProvider(idProvider: idProvider);
    isLoadingUnsubscribe.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        if (Get.isOverlaysOpen) Get.back();
        getDetail();
      },
    );
  }
}
