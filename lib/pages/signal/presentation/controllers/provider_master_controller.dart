import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/signal/data/signal_repo.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_detail_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/signal_controller.dart';
import 'package:gic_mobile/pages/signal/presentation/views/provider_master/add_account_provider.dart';
import 'package:gic_mobile/pages/signal/presentation/views/provider_master/add_account_success.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/status_utils.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:image_picker/image_picker.dart';

class ProviderMasterController extends GetxController {
  final isLoading = false.obs;
  final showDeleteButton = false.obs;

  final formKey = GlobalKey<FormState>();
  final nickNameCtrl = TextEditingController();
  final bioCtrl = TextEditingController();
  final feeSubscriberCtrl = TextEditingController();
  final selectedOption = Rxn<int>(1);

  final signalProviderType = <ItemEntity>[].obs;

  final canSubmit = false.obs;

  final photoPath = ''.obs;
  final signalTnc = ''.obs;

  late RefreshControllerHelper<ProviderDetailEntity>
      myProviderRefreshCtrlHelper =
      RefreshControllerHelper<ProviderDetailEntity>(
    loadList: (page) => repo.getMyProviderList(
      page: page,
      limit: 10,
    ),
  );

  final ISignalRepository repo;

  ProviderMasterController(this.repo);

  @override
  void onInit() {
    getPublicFile();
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
    final formValid = formKey.currentState?.validate() ?? false;
    if (formValid) {
      canSubmit.value = true;
    }
  }

  Future<void> changeImageByGallery() async {
    final picker = ImagePicker();
    final photo = await picker.pickImage(source: ImageSource.gallery);
    final result = photo?.path;
    photoPath.value = result!;
  }

  Future<void> addAccountProvider() async {
    if (UserInfoUtils().kycStatus != StatusUtil.approved) {
      errorSnackbar('gicTrade.kycNotVerified'.tr);
      return;
    }

    final res = await repo.getSignalProviderType();
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      signalProviderType.value = r;
      Get.to(() => const AddAccountProvider());
    });
  }

  Future<void> registerSignalProvider() async {
    final formValid = formKey.currentState?.validate() ?? false;
    if (!formValid || photoPath.isEmpty) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_signal_create_provider');

    isLoading.value = true;
    final res = await repo.sendProviderRegister(
      name: nickNameCtrl.text,
      description: bioCtrl.text,
      displayImage: photoPath.value,
      subscriberCharge: selectedOption.value == 2 ? feeSubscriberCtrl.text : '',
      signalProviderTypeId: selectedOption.value ?? 1,
    );
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      myProviderRefreshCtrlHelper.refresh();
      Utils.isControllerRegisteredThen<SignalController>((ctrl) {
        ctrl.postRefresh.refresh();
        ctrl.providerRefresh.refresh();
        ctrl.followedProviderHelper.refresh();
      });

      nickNameCtrl.clear();
      bioCtrl.clear();
      photoPath.value = '';
      selectedOption.value = 1;

      Get.off(
        () => AddAccountSuccess(
          providerId: r.id.toString(),
        ),
      );
    });
    isLoading.value = false;
  }

  Future<void> onDeleteProvider({
    required String idProvider,
    required String nickname,
  }) async {
    final res = await SignalRoutes.goToProviderDelete(
      idProvider,
      accountName: nickname,
    );

    if (res ?? false) {
      myProviderRefreshCtrlHelper.refresh();
    }
  }
}
