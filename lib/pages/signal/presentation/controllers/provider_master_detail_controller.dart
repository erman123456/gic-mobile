import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/signal/data/signal_repo.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_detail_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_master_controller.dart';
import 'package:gic_mobile/pages/signal/presentation/views/provider_master/change_subscriber_fee.dart';
import 'package:gic_mobile/pages/signal/presentation/views/provider_master/edit_account_provider.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/status_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:image_picker/image_picker.dart';

class ProviderMasterDetailController extends GetxController {
  late String idProvider;

  final isLoading = false.obs;
  final canSubmit = true.obs;

  final formKey = GlobalKey<FormState>();
  final nickNameCtrl = TextEditingController();
  final bioCtrl = TextEditingController();
  final feeSubscriberCtrl = TextEditingController();
  final selectedSignalOption = Rxn<int>(0);

  final signalProviderType = <ItemEntity>[].obs;

  final photoPath = ''.obs;
  final displayImage = ''.obs;
  final signalTnc = ''.obs;

  final detailData = Rxn<ProviderDetailEntity>();

  late RefreshControllerHelper<PostEntityItem> signalHelper =
      RefreshControllerHelper<PostEntityItem>(
    initialRefresh: false,
    loadList: (page) => repo.getPostByProvider(
      idProvider: idProvider,
      limit: 10,
      page: page,
    ),
  );

  final changeFeeInfo = Rxn<String>();

  final ISignalRepository repo;

  ProviderMasterDetailController(this.repo);

  @override
  void onInit() {
    idProvider = SignalRoutes.getIdProvider() ?? '';
    if (idProvider.isEmpty) {
      Get.back();
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_signal_digital_provider');

    getPublicFile();
    getDetail(idProvider).then(
      (value) => signalHelper.refresh(),
    );
    getInfoSignalChangeFee();

    super.onInit();
  }

  Future<void> getPublicFile() async {
    final res = await repo.getPublicFile();
    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        signalTnc.value = r.tncSignal;
      },
    );
  }

  void onTapTermShow() {
    Get.to(
      () => TncPdfView(
        title: 'Signal Provider',
        url: signalTnc.value,
      ),
    );
  }

  void validateForm() {
    canSubmit.value = formKey.currentState?.validate() ?? false;
  }

  Future<void> changeImageByGallery() async {
    final picker = ImagePicker();
    await picker
        .pickImage(
      source: ImageSource.gallery,
    )
        .then((value) {
      final result = value?.path;
      photoPath.value = result!;
      displayImage.value = '';
    });
  }

  Future<void> getDetail(String id) async {
    isLoading.value = false;
    final res = await repo.getProviderDetail(idProvider: id);

    res.fold(
      (l) => errorSnackbar(l),
      (r) => detailData.value = r,
    );
  }

  Future<void> updateProviderProfile() async {
    isLoading.value = true;
    validateForm();
    final charge =
        selectedSignalOption.value == 1 ? null : feeSubscriberCtrl.text;

    AnalyticsHandler.logEvent(name: 'trc_gic_signal_edit_profile');
    AnalyticsHandler.logEvent(name: 'trc_gic_signal_edit_fee');

    final res = await repo.sendProviderUpdateProfile(
      providerId: idProvider,
      name: nickNameCtrl.text,
      description: bioCtrl.text,
      displayImage: displayImage.value.isNotEmpty ? '' : photoPath.value,
    );

    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      getDetail(idProvider);
      Get.back(closeOverlays: true);
      Utils.isControllerRegisteredThen<ProviderMasterController>((ctrl) {
        ctrl.myProviderRefreshCtrlHelper.refresh();
      });
      successSnackbar('message.signalProviderUpdated'.tr);
    });
    isLoading.value = false;
  }

  Future<void> updateProviderFee() async {
    isLoading.value = true;
    validateForm();
    final charge =
        selectedSignalOption.value == 1 ? null : feeSubscriberCtrl.text;

    final res = await repo.sendProviderUpdateFee(
      providerId: idProvider,
      subscriberCharge: charge,
      signalProviderTypeId: selectedSignalOption.value ?? -1,
    );
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      getDetail(idProvider);
      Get.back(closeOverlays: true);
      Utils.isControllerRegisteredThen<ProviderMasterController>((ctrl) {
        ctrl.myProviderRefreshCtrlHelper.refresh();
      });
      successSnackbar('message.signalProviderUpdated'.tr);
    });
    isLoading.value = false;
  }

  Future<void> onTapEditProvider() async {
    if (detailData.value?.status.id == StatusUtil.pendingDelete) {
      errorSnackbar('signal.deletePendingAlert'.tr);
      return;
    }
    isLoading.value = true;
    Get.to(const EditAccountProvider());
    final data = detailData.value!;
    nickNameCtrl.text = data.name;
    bioCtrl.text = data.description;
    displayImage.value = data.displayImage;
    isLoading.value = false;
  }

  Future<void> onTapChangeSubscriberFee() async {
    if (detailData.value?.status.id == StatusUtil.pendingDelete) {
      errorSnackbar('signal.deletePendingAlert'.tr);
      return;
    }

    isLoading.value = true;
    Get.to(const ChangeSubscriberFee());
    final data = detailData.value!;
    selectedSignalOption.value = data.signalProviderType.id;
    feeSubscriberCtrl.text = data.subscriberCharge.toString();
    final res = await repo.getSignalProviderType();
    res.fold((l) {
      errorSnackbar(l);
    }, (r) => signalProviderType.value = r);

    isLoading.value = false;
  }

  Future<void> onTapManageSignal() async {
    if (detailData.value?.status.id == StatusUtil.pendingDelete) {
      errorSnackbar('signal.deletePendingAlert'.tr);
      return;
    }

    SignalRoutes.goToManageSignal(idProvider);
  }

  Future<void> onChangeProviderType(int? idType) async {
    if (idType == null) return;
    canSubmit.value =
        idType != 2 || double.parse(feeSubscriberCtrl.text) >= 0.1;
    selectedSignalOption.value = idType;
  }

  Future<void> onTapCreateSignal() async {
    if (detailData.value?.status.id == StatusUtil.pendingDelete) {
      errorSnackbar('signal.deletePendingAlert'.tr);
      return;
    }

    await SignalRoutes.goToCreateSignal(idProvider);
    getDetail(idProvider);
    signalHelper.refresh();
  }

  Future<void> getInfoSignalChangeFee() async {
    final res = await repo.getInfoGuide(slugName: 'signal-change-fee');
    res.fold(
      (l) => null,
      (r) => changeFeeInfo.value = r.description,
    );
  }
}
