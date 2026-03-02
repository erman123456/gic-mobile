import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/common/provider/public_file_provider.dart';
import 'package:gic_mobile/pages/signal/data/signal_repo.dart';
import 'package:gic_mobile/pages/signal/domain/entity/subscribe_fee_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/views/subscribe_signal/subscribe_success_view.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class SubscribeController extends GetxController {
  late String idProvider;

  final data = Rxn<SubscribeFeeEntity>();
  final isLoading = false.obs;
  final isLoadingSubmit = false.obs;

  final providerName = ''.obs;
  final tncUrl = ''.obs;

  final guideInfoSignalBilling = Rxn<String>();

  final ISignalRepository repo;

  final IPublicFileProvider publicFileProvider;

  SubscribeController(this.repo, this.publicFileProvider);

  @override
  void onInit() {
    idProvider = SignalRoutes.getIdProvider() ?? '';
    if (idProvider.isEmpty) {
      Get.back();
      return;
    }

    getTnc();
    getFee(idProvider);
    getProviderDetail(idProvider);
    getGuideInfoSignalBilling();
    super.onInit();
  }

  Future<void> getFee(String idProvider) async {
    isLoading.value = true;
    final res = await repo.getSubscribeFee(idProvider: idProvider);
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => data.value = r,
    );
  }

  Future<void> getProviderDetail(String idProvider) async {
    final res = await repo.getProviderDetail(idProvider: idProvider);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => providerName.value = r.name,
    );
  }

  Future<void> getTnc() async {
    final res = await publicFileProvider.getPublicFile();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => tncUrl.value = r.tncSignal,
    );
  }

  Future<void> doSubscribe() async {
    AnalyticsHandler.logEvent(name: 'trc_gic_signal_subscribe');

    isLoadingSubmit.value = true;
    final res = await repo.subscribeProvider(idProvider: idProvider);
    isLoadingSubmit.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => Get.off(() => const SubscribeSuccessView()),
    );
  }

  Future<void> getGuideInfoSignalBilling() async {
    final res = await repo.getInfoGuide(slugName: "info-signal-billing");
    res.fold(
      (l) => errorSnackbar(l),
      (r) => guideInfoSignalBilling.value = r.description,
    );
  }

  void onTapTermShow() {
    Get.to(
      () => TncPdfView(
        title: 'signal.tnc.section2'.tr,
        url: tncUrl.value,
      ),
    );
  }
}
