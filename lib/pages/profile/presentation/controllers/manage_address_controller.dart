import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/crypto_recipient_address_entity.dart';
import 'package:gic_mobile/pages/profile/data/repo/manage_address_repository.dart';
import 'package:gic_mobile/routes/route_group/profile_routes.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/view/verify_pin_view.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class ManageAddressController extends GetxController {
  final isLoadingAddress = false.obs;
  final listAddress = RxList<CryptoRecipientAddressEntity>();

  final isLoadingDeleteAddress = false.obs;

  final IManageAddressRepository repo;

  ManageAddressController(this.repo);

  @override
  void onInit() {
    getAddressList();

    super.onInit();
  }

  Future<void> getAddressList() async {
    isLoadingAddress.value = true;
    final res = await repo.getAddressList();
    isLoadingAddress.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => listAddress.value = r,
    );
  }

  Future<void> addAddress() async {
    checkIfPinSet(
      pageTitle: 'manageAddress.addNewAddress'.tr,
      contentTitle: 'manageAddress.pinNotSet.title'.tr,
      contentSubtitle: 'manageAddress.pinNotSet.subtitle'.tr,
      onPinSet: () async {
        await ProfileRoutes.goToAddAddress();
      },
    );
  }

  Future<void> editAddress(int id) async {
    await checkIfPinSet(
      pageTitle: 'manageAddress.editAddress'.tr,
      contentTitle: 'manageAddress.pinNotSet.title'.tr,
      contentSubtitle: '',
      onPinSet: () async {
        await ProfileRoutes.goToEditAddress(id);
        getAddressList();
      },
    );
  }

  Future<void> deleteAddress(int id) async {
    await checkIfPinSet(
      pageTitle: 'manageAddress.deleteDialog.title'.tr,
      contentTitle: 'manageAddress.pinNotSet.title'.tr,
      contentSubtitle: '',
      onPinSet: () async {
        await showConfirmationDialog(
          title: 'manageAddress.deleteDialog.title'.tr,
          bodyText: 'manageAddress.deleteDialog.body'.tr,
          labelConfirm: 'btnDelete'.tr,
          labelReject: 'label.back'.tr,
          isLoadingConfirm: isLoadingDeleteAddress,
          onTapConfirm: () async {
            await Get.to(
              () => VerifyPinView(
                onBiometricAuthenticated: (isAuthenticated) =>
                    isAuthenticated ? callDeleteAddress(id: id) : null,
                onConfirm: (pin) => callDeleteAddress(id: id, pin: pin),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> callDeleteAddress({required int id, String? pin}) async {
    isLoadingDeleteAddress.value = true;
    final res = await repo.deleteAddressList(id: id, pin: pin);
    isLoadingDeleteAddress.value = false;

    res.fold(
      (l) => errorSnackbar(l?.message),
      (r) => getAddressList(),
    );
  }

  Future<void> checkIfPinSet({
    required String pageTitle,
    required String contentTitle,
    required String contentSubtitle,
    required Function onPinSet,
  }) async {
    if (!UserInfoUtils().isPinActive) {
      await Get.to(
        () => Scaffold(
          appBar: DefaultAppBar(title: pageTitle),
          body: PageBlankView(
            title: contentTitle,
            subTitle: contentSubtitle,
            imageSvg: Assets.panaIllustMyPassword,
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
          ).center(),
          bottomNavigationBar: DefaultSubmitButton(
            label: 'profile.setPin'.tr,
            onTap: () async {
              await ProfileRoutes.goToStatusPin();
              Get.back();
            },
          ),
        ),
      ); // Get.to

      if (!UserInfoUtils().isPinActive) {
        return;
      }
    }

    onPinSet();
  }
}
