import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/data/gic_verse_repository.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/claim_gas_fee_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_free_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/gic_verse_controller.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/my_nft_controller.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/nft_store_controller.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/otp_verification_view.dart';
import 'package:gic_mobile/shared/widget/qr_scanner.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class TransferNftController extends GetxController {
  late String idMyNft;

  final type = Rx<int>(-1);

  final tabIndex = 0.obs;

  final nftDetail = Rxn<MyNftEntity>();
  final freeNftDetail = Rxn<MyFreeNftEntity>();

  final depositFormKey = GlobalKey<FormState>();
  final addressSendCtrl = TextEditingController();
  final errorAddressSendCtrl = Rxn<String>();

  final gasFee = Rxn<ClaimGasFeeEntity>();

  final ownCryptoAddress = ''.obs;

  final addressReceiveCtrl = TextEditingController();

  final updateGasFeeDebounceTag = 'updateGasFee';

  final IGicVerseRepository repo;

  TransferNftController(this.repo);

  @override
  void onInit() {
    idMyNft = GicVerseRoutes.getIdMyNft();
    type.value = GicVerseRoutes.getType();

    if (idMyNft.isEmpty || type.value == -1) {
      Get.back();
      return;
    }

    ownCryptoAddress.listen((val) => addressReceiveCtrl.text = val);

    if (type.value == 1) {
      getNftDetail(idNft: idMyNft);
    } else if (type.value == 2) {
      getFreeNftDetail(idNft: idMyNft);
    }

    getAddress();

    addressSendCtrl.addListener(() {
      EasyDebounce.debounce(
        updateGasFeeDebounceTag,
        const Duration(milliseconds: 1000),
        () => updateGasFee(),
      );
    });

    super.onInit();
  }

  @override
  void onClose() {
    EasyDebounce.cancel(updateGasFeeDebounceTag);

    super.onClose();
  }

  void changePage(int index) {
    if (index != tabIndex.value) {
      tabIndex.value = index;
    }
  }

  Future<void> getNftDetail({required String idNft}) async {
    final res = await repo.getMyNftDetail(idNft: idNft);

    res.fold(
      (l) => errorSnackbar(l),
      (r) => nftDetail.value = r,
    );
  }

  Future<void> getFreeNftDetail({required String idNft}) async {
    final res = await repo.getMyFreeNftDetail(idNft: idNft);

    res.fold(
      (l) => errorSnackbar(l),
      (r) => freeNftDetail.value = r,
    );
  }

  Future<void> getAddress() async {
    final res = await repo.getAddressWgict();

    res.fold(
      (l) {
        errorSnackbar(l);
        ownCryptoAddress.value = '-';
      },
      (r) => ownCryptoAddress.value = r.address,
    );
  }

  Future<void> updateGasFee() async {
    // validate address length BEP-20
    if (addressSendCtrl.text.length < 40) {
      return;
    }

    gasFee.value = null;

    final res = await repo.getGasFeeTransfer(
      idNft: idMyNft,
      toAddress: addressSendCtrl.text,
      type: type.value,
    );

    res.fold(
      (l) => errorSnackbar(l),
      (r) => gasFee.value = r,
    );
  }

  Future<void> onScanQrAddress() async {
    Get.to(
      () => QrScanner(
        onScanComplete: (res) {
          Get.back();
          addressSendCtrl.text = res;
        },
      ),
    );
  }

  Future<void> sendNft() async {
    final formValid = depositFormKey.currentState?.validate() ?? false;
    if (addressSendCtrl.text == ownCryptoAddress.value) {
      errorSnackbar('label.warning.addressCheck'.tr);
      return;
    }
    if (!formValid) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    verifyOtp();
  }

  Future<void> verifyOtp() async {
    Get.to(
      () => OtpVerificationView(
        appBarTitle: 'Transfer NFT',
        btnVerifyLabel: 'btnNext'.tr,
        onTapSendEmail: () async {
          final res = await repo.sendTransferEmailOtp();
          return res.fold((l) => 1, (r) => r.expirationTime);
        },
        onTapSendSms: () async {
          final res = await repo.sendTransferSmsOtp(type: 2);
          return res.fold((l) => 1, (r) => r.expirationTime);
        },
        onTapSendWa: () async {
          final res = await repo.sendTransferSmsOtp(type: 1);
          return res.fold((l) => 1, (r) => r.expirationTime);
        },
        onTapVerify: (email, sms) async {
          final res = await repo.transferNft(
            idNft: idMyNft,
            smsOtpCode: sms,
            emailOtpCode: email,
            toAddress: addressSendCtrl.text,
            type: type.value,
          );

          return res.fold(
            (l) {
              errorSnackbar(l?.message);
              return l?.dataFail;
            },
            (r) async {
              Get.to(
                () => TaskSuccessView(
                  disableBackButton: true,
                  appBarTitle: 'Transfer NFT',
                  iconPath: Assets.panaIllustMailSend,
                  isPngImage: true,
                  text1: 'gicVerse.transferNft.success.title'.tr,
                  text2: 'gicVerse.transferNft.success.body'.tr,
                  textButton: 'Back To GIC Verse',
                  onTapButton: () async {
                    Get.until(ModalRoute.withName(GicVerseRoutes.main));

                    Utils.isControllerRegisteredThen<GicVerseController>(
                      (ctrl) =>
                          ctrl.selectedTabIndex.value = ctrl.myNftTabIndex,
                    );

                    await Utils.delay();

                    Utils.isControllerRegisteredThen<MyNftController>(
                      (ctrl) => ctrl.myNftListHelper.requestRefresh(),
                    );

                    Utils.isControllerRegisteredThen<NftStoreController>(
                      (ctrl) => ctrl.nftStoreListHelper.refresh(),
                    );
                  },
                ),
              );
              return null;
            },
          );
        },
      ),
    );
  }
}
