import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/crypto_iso_entity.dart';
import 'package:gic_mobile/pages/profile/data/repo/manage_address_repository.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/manage_address_controller.dart';
import 'package:gic_mobile/routes/route_group/profile_routes.dart';
import 'package:gic_mobile/shared/api/api_response.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/verify_pin_view.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/qr_scanner.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class AddEditAddressController extends GetxController {
  // ini khusus klo edit
  late int idAddress;
  final isEditMode = false.obs;

  final isoList = RxList<CryptoIsoEntity>();
  final isoSelected = Rxn<CryptoIsoEntity>();

  final isLoadingNetwork = false.obs;
  final networkList = RxList<Tuple2<int, String>>();
  final networkSelected = Rxn<Tuple2<int, String>>();

  final formKey = GlobalKey<FormState>();
  final labelCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final isLoadingSave = false.obs;

  final IManageAddressRepository repo;

  AddEditAddressController(this.repo);

  @override
  void onInit() {
    idAddress = ProfileRoutes.getId();
    if (idAddress != -1) {
      isEditMode.value = true;
      getDetailAddress(id: idAddress);
    }

    getIsoList();

    isoSelected.listen(
      (i) => i != null ? getNetworkList(i.id) : null,
    );

    super.onInit();
  }

  Future<void> getIsoList() async {
    final res = await repo.getIsoCurrencies(isCrypto: true);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => isoList.value = r,
    );
  }

  Future<void> getDetailAddress({required int id}) async {
    final res = await repo.detailAddress(id: id);

    res.fold(
      (l) {
        errorSnackbar(l);
        Get.back();
      },
      (r) {
        isoSelected.value = r.currency;
        labelCtrl.text = r.label;
        addressCtrl.text = r.address;
        networkSelected.value = Tuple2(r.network.id, r.network.name);
      },
    );
  }

  Future<void> selectIso() async {
    Get.to(
      () => Scaffold(
        appBar: DefaultAppBar(title: 'label.selectCurrency'.tr),
        body: ListView.separated(
          itemCount: isoList.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, i) {
            final currItem = isoList[i];
            return ListTile(
              horizontalTitleGap: 12,
              leading: DefaultImageNetwork(
                  imageUrl: currItem.leading, width: 32, height: 32),
              title: Text(currItem.name),
              trailing: currItem.iso != isoSelected.value?.iso
                  ? null
                  : SvgPicture.asset(Assets.check, width: 21, height: 21),
              onTap: () {
                isoSelected.value = currItem;
                Get.back();
              },
            );
          },
        ),
      ),
    );
  }

  Future<void> getNetworkList(int type) async {
    isLoadingNetwork.value = true;
    final res = await repo.getCryptoNetwork(type: type);
    isLoadingNetwork.value = false;

    res.fold(
      (l) {
        errorSnackbar(l);
        networkList.clear();
        networkSelected.value = null;
      },
      (r) {
        if (r.isEmpty) {
          networkList.clear();
          networkSelected.value = null;
          return;
        }

        networkList.value = r.map((i) => Tuple2(i.id, i.name)).toList();
        networkSelected.value = networkList[0];
      },
    );
  }

  Future<void> onScanQrAddress() async {
    Get.to(
      () => QrScanner(
        onScanComplete: (res) {
          Get.back();
          addressCtrl.text = res;
        },
      ),
    );
  }

  bool validateForm() {
    return isoSelected.value == null ||
        networkSelected.value == null ||
        !(formKey.currentState?.validate() ?? false);
  }

  Future<void> saveAddress() async {
    if (validateForm()) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    Get.to(
      () => VerifyPinView(
        onBiometricAuthenticated: (isAuthenticated) =>
            isAuthenticated ? callSaveAddress() : null,
        onConfirm: (pin) => callSaveAddress(pin: pin),
      ),
    );
  }

  Future<void> callSaveAddress({String? pin}) async {
    isLoadingSave.value = true;
    Either<ErrorResponse?, void> res;
    if (isEditMode.isTrue) {
      res = await repo.updateAddress(
        id: idAddress,
        type: isoSelected.value?.id ?? -1,
        label: labelCtrl.text,
        address: addressCtrl.text,
        network: networkSelected.value?.value1 ?? -1,
        pin: pin,
      );
    } else {
      res = await repo.addAddress(
        type: isoSelected.value?.id ?? -1,
        label: labelCtrl.text,
        address: addressCtrl.text,
        network: networkSelected.value?.value1 ?? -1,
        pin: pin,
      );
    }
    isLoadingSave.value = false;

    res.fold(
      (l) => errorSnackbar(l?.message),
      (r) {
        Get.back();
        Utils.isControllerRegisteredThen<ManageAddressController>(
          (ctrl) => ctrl.getAddressList(),
        );
      },
    );
  }
}
