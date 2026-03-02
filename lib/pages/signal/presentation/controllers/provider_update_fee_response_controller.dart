import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/data/signal_repo.dart';
import 'package:gic_mobile/pages/signal/domain/entity/change_fee_notification_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/change_fee_provider_entity.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/dialog_confirmation.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ProviderUpdateFeeResponseController extends GetxController {
  final changeFeeNotification = Rxn<ChangeFeeNotificationEntity>();
  final changeFeeProvider = Rxn<ChangeFeeProviderEntity>();
  final postId = "".obs;
  final providerId = "".obs;
  final isLoading = true.obs;
  final unsubscribeInfo = "".obs;
  final hasRespond = true.obs;

  final ISignalRepository repo;

  ProviderUpdateFeeResponseController(this.repo);

  @override
  void onInit() {
    // di api kirimnya int
    postId.value = Get.arguments['id'].toString(); // di API pake ID
    providerId.value = Get.arguments['provider_id'].toString();

    if (postId.isEmpty || providerId.isEmpty) {
      Get.back();
      return;
    }

    getChangeFeeNotification();
    getUnsubInfo();
    getChangeFeeProvider();

    super.onInit();
  }

  Future<void> getChangeFeeNotification() async {
    isLoading.value = true;
    final res = await repo.getChangeFeeNotification(postId: postId.value);
    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        changeFeeNotification.value = r;
        hasRespond.value = r.hasRespond;
      },
    );
    isLoading.value = false;
  }

  Future<void> getChangeFeeProvider() async {
    isLoading.value = true;
    final res = await repo.getChangeFeeProvider(providerId: providerId.value);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => changeFeeProvider.value = r,
    );
    isLoading.value = false;
  }

  Future<void> getUnsubInfo() async {
    final res =
        await repo.getInfoGuide(slugName: 'info-delete-provider-signal');
    res.fold(
      (l) => null,
      (r) => unsubscribeInfo.value = r.description,
    );
  }

  Future<void> onTapUnsubscribe() async {
    await Get.dialog(
      DialogConfirmation(
        titleText: 'signal.btnUnsubscribe'.trParams(
          {'masterName': changeFeeNotification.value?.providerName ?? ''},
        ),
        subtitleText: unsubscribeInfo.value,
        onTapAccept: () async {
          Get.back();
          await rejectUpdateFee();
        },
      ),
    );
  }

  Future<void> rejectUpdateFee() async {
    isLoading.value = true;
    final res = await repo.rejectUpdateFee(providerId: postId.value);
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => Utils.getBackToMain(thenToNotification: true),
    );
  }
}
