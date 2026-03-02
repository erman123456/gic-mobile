import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/provider/public_file_provider.dart';
import 'package:gic_mobile/pages/signal/data/signal_repo.dart';
import 'package:gic_mobile/pages/signal/domain/entity/change_fee_provider_entity.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ProviderUpdateFeeConfirmationController extends GetxController {
  final isLoading = true.obs;
  final isLoadingSubmit = false.obs;

  final changeFeeProvider = Rxn<ChangeFeeProviderEntity>();
  final providerId = "".obs;
  final postId = "".obs;

  final showDepositButton = true.obs;
  final tncUrl = "".obs;
  final guideInfoSignalBilling = Rxn<String>();

  final ISignalRepository repo;
  final IPublicFileProvider publicFileProvider;

  ProviderUpdateFeeConfirmationController(
    this.repo,
    this.publicFileProvider,
  );

  @override
  void onInit() {
    providerId.value = SignalRoutes.getIdProvider() ?? '';
    postId.value = SignalRoutes.getIdPost() ?? '';

    if (providerId.isEmpty || postId.isEmpty) {
      Get.back();
      return;
    }

    getChangeFeeProvider();
    getTnc();
    getGuideInfoSignalBilling();

    super.onInit();
  }

  Future<void> getChangeFeeProvider() async {
    isLoading.value = true;
    final res = await repo.getChangeFeeProvider(providerId: providerId.value);
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        changeFeeProvider.value = r;
        showDepositButton.value = r.balance < r.totalFee;
      },
    );
  }

  Future<void> getTnc() async {
    final res = await publicFileProvider.getPublicFile();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => tncUrl.value = r.tncSignal,
    );
  }

  Future<void> getGuideInfoSignalBilling() async {
    final res = await repo.getInfoGuide(slugName: "signal-subsribe-renew");

    res.fold(
      (l) => errorSnackbar(l),
      (r) => guideInfoSignalBilling.value = r.description,
    );
  }

  Future<void> onTapProviderUpdate() async {
    isLoadingSubmit.value = true;
    final res = await repo.approveUpdateFee(providerId: postId.value);
    isLoadingSubmit.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => Get.to(
        () => TaskSuccessView(
          appBarTitle: 'signal.changeFeeSuccess.title'.tr,
          disableBackButton: true,
          isPngImage: true,
          iconPath: Assets.panaIllustSubscriptions,
          text1: 'signal.changeFeeSuccess.title'.tr,
          text2: 'signal.changeFeeSuccess.subTitle'.tr,
          textButton: 'error.backToHomeBtn'.tr,
          onTapButton: () => Utils.getBackToMain(thenToNotification: true),
        ),
      ),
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
