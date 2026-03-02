import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/app_features_entity.dart';
import 'package:gic_mobile/pages/common/repository/common_repository.dart';
import 'package:gic_mobile/pages/crypto_transfer/data/crypto_transfer_repo.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/crypto_address_entity.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/crypto_recipient_address_entity.dart';
import 'package:gic_mobile/pages/profile/data/repo/manage_address_repository.dart';
import 'package:gic_mobile/routes/route_group/crypto_transfer_routes.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/otp_verification_view.dart';
import 'package:gic_mobile/shared/view/select_withdrawal_address_view.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/qr_scanner.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class CryptoTransferController extends GetxController {
  final Rx<Widget> bottomNavWidget = Rx(const SizedBox());

  final withdrawFormKey = GlobalKey<FormState>();
  final amountSendCtrl = TextEditingController();
  final addressSendCtrl = TextEditingController();
  final labelSendCtrl = TextEditingController();

  final isLoadingAddress = false.obs;
  final selectedAddress = Rxn<CryptoRecipientAddressEntity>();
  final listAddress = RxList<CryptoRecipientAddressEntity>();

  final networkList = RxList<Tuple2<int, String>>();
  final networkSelected = Rxn<Tuple2<int, String>>();

  final isSaveAddr = false.obs;

  final isLoadingGenAddress = false.obs;
  final addressReceiveCtrl = TextEditingController();
  final tabIndex = 0.obs;

  final iso = ''.obs;
  final isoId = Rxn<int>();

  final addressExample =
      Rx<String>('cryptoTransfer.send.hint.address'.trParams({'iso': 'GICT'}));
  final walletBalance = '0.00'.obs;
  final walletBalanceValue = 0.0.obs;
  final currencyIcon = Rxn<String>();

  final appBarTitle = ''.obs;
  final isAppFeaturesLoading = false.obs;
  final featWd = Rxn<AppFeaturesEntity>();
  final featDepo = Rxn<AppFeaturesEntity>();

  final cryptoAddrData = Rxn<CryptoAddressEntity>();

  final ICryptoTransferRepository repo;
  final ICommonRepository commonRepo;
  final IManageAddressRepository manageAddrRepo;

  CryptoTransferController(
    this.repo,
    this.commonRepo,
    this.manageAddrRepo,
  );

  @override
  void onInit() {
    final isoArg = CryptoTransferRoutes.getIso();
    final pageArg = CryptoTransferRoutes.getSetPage();

    if (isoArg == null || pageArg == null) {
      Get.back();
      return;
    }

    iso.value = isoArg;

    getNetworkRecipientAddrAndUserAddr();

    // set first opened page
    final setPage = pageArg;
    if (setPage == CryptoTransferRoutes.withdrawPage) {
      changePage(0);
    }
    if (setPage == CryptoTransferRoutes.depositPage) {
      changePage(1);
    }

    getAppFeatures();

    cryptoAddrData.listen((val) {
      addressReceiveCtrl.text = val?.address ?? '';
    });

    // set appbar type from iso
    tabIndex.listenAndPump((val) {
      final type = tabIndex.value == 0 ? 'btnWithdraw'.tr : 'btnDeposit'.tr;
      appBarTitle.value = '$type ${iso.value}';
    });

    bottomNavWidget.value = _bottomNav();

    if (iso.value == 'GICT') {
      getBalance();
      featWd.listen((val) {
        if (val?.isActive ?? false) {
          // getAddressGict();
        }
      });
    }

    if (iso.value == 'WGICT') {
      getBalanceWgict();

      featWd.listen((val) {
        if (val?.isActive ?? false) {
          // getAddressWgict();
        }
      });

      addressExample.value =
          'cryptoTransfer.send.hint.address'.trParams({'iso': 'WGICT (BEP20)'});
    }

    isSaveAddr.listen((_) {
      withdrawFormKey.currentState?.validate();
    });

    super.onInit();
  }

  Future<void> getNetworkRecipientAddrAndUserAddr() async {
    isLoadingAddress.value = true;
    final res = await manageAddrRepo.getIsoCurrencies(isCrypto: true);
    res.fold(
      (l) {
        errorSnackbar(l);
        isLoadingAddress.value = false;
      },
      (r) async {
        final currCurrency = r.firstWhere((e) => e.iso == iso.value);
        final isoId = currCurrency.id;

        currencyIcon.value = currCurrency.leading;

        this.isoId.value = isoId;

        final resNetwork = await manageAddrRepo.getCryptoNetwork(type: isoId);
        resNetwork.fold(
          (l) => errorSnackbar(l),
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

        final resUserAddr = await repo.getAddress(id: isoId);
        resUserAddr.fold(
          (l) => errorSnackbar(l),
          (r) => cryptoAddrData.value = r,
        );

        final resRecipientAddress =
            await manageAddrRepo.getAddressList(type: isoId);
        resRecipientAddress.fold(
          (l) => errorSnackbar(l),
          (r) => listAddress.value = r,
        );

        isLoadingAddress.value = false;
      },
    );
  }

  Future<void> generateAddress() async {
    if (isoId.value == null) {
      return errorSnackbar('isoId Error');
    }

    isLoadingGenAddress.value = true;
    final res = await repo.generateAddress(id: isoId.value ?? -1);
    isLoadingGenAddress.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => cryptoAddrData.value = CryptoAddressEntity(
        info: '',
        isGenerated: true,
        address: r.address,
      ),
    );
  }

  Future<void> analyticEvent() async {
    if (iso.isEmpty) return;

    if (tabIndex.value == 0) {
      // wd
      AnalyticsHandler.logEvent(name: "trc_withdraw_${iso.toLowerCase()}");
    }
  }

  Future<void> getBalance() async {
    final res = await repo.getBalance();

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        walletBalance.value = r.gicGict.toPriceFormat();
        walletBalanceValue.value = r.gicGict.toDouble();
      },
    );
  }

  Future<void> getBalanceWgict() async {
    final res = await repo.getBalanceWgict();

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        walletBalanceValue.value = r
            .firstWhere((element) => element.iso == 'WGICT')
            .balance
            .toDouble();

        walletBalance.value = walletBalanceValue.value.toPriceFormat();
      },
    );
  }

  // Future<void> getAddressGict() async {
  //   final res = await repo.getAddressGict();
  //
  //   res.fold(
  //     (l) => errorSnackbar(l),
  //     (r) => cryptoAddress.value = r.address,
  //   );
  // }

  // Future<void> getAddressWgict() async {
  //   final res = await repo.getAddressWgict();
  //
  //   res.fold(
  //     (l) => errorSnackbar(l),
  //     (r) => cryptoAddress.value = r.address,
  //   );
  // }

  Future<void> withdrawCrypto() async {
    final formValid = withdrawFormKey.currentState?.validate() ?? false;
    if (addressSendCtrl.text == cryptoAddrData.value?.address.toString()) {
      errorSnackbar('label.warning.addressCheck'.tr);
      return;
    }
    if (!formValid || networkSelected.value == null) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    AnalyticsHandler.logEvent(name: "trc_deposit_${iso.toLowerCase()}");

    final amount = double.tryParse(amountSendCtrl.text) ?? 0;
    // isSendLoading.value = true;
    // final data = WithdrawCryptoEntity(
    //   iso: iso.value,
    //   address: addressSendCtrl.text,
    //   amount: amount,
    // );

    // return Get.toNamed(Routes.withdrawVerification, arguments: {
    //   'iso': iso.value,
    //   'data': data,
    // });

    await Get.to(
      () => OtpVerificationView(
        appBarTitle:
            'withdraw.verification.title'.trParams({'intent': iso.value}),
        btnVerifyLabel: 'btnNext'.tr,
        onTapSendEmail: () async {
          final res = await repo.sendWdOtpEmail(
            amount: amount,
            address: addressSendCtrl.text,
            iso: iso.value,
          );
          return res.fold((l) => 1, (r) => r.expirationTime);
        },
        onTapSendSms: () async {
          final res = await repo.sendWdOtpPhone(
            type: 2,
            amount: amount,
            address: addressSendCtrl.text,
            iso: iso.value,
          );
          return res.fold((l) => 1, (r) => r.expirationTime);
        },
        onTapSendWa: () async {
          final res = await repo.sendWdOtpPhone(
            type: 1,
            amount: amount,
            address: addressSendCtrl.text,
            iso: iso.value,
          );
          return res.fold(
            (l) => 1,
            (r) => r.expirationTime,
          );
        },
        onTapVerify: (email, sms) async {
          final res = await repo.sendWd(
            iso: iso.value,
            smsOtp: sms,
            emailOtp: email,
            address: addressSendCtrl.text,
            amount: amount,
            isSave: isSaveAddr.value,
            label: labelSendCtrl.text,
            network: networkSelected.value?.value1 ?? -1,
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
                  appBarTitle:
                      'withdraw.title'.trParams({'currencyIso': iso.value}),
                  iconPath: Assets.panaIllustAtm,
                  isPngImage: true,
                  text1: 'fundTransfer.verification.success.title'
                      .trParams({'currencyIso': iso.value}),
                  text2: 'fundTransfer.verification.success.description'
                      .trParams({'currencyIso': iso.value}),
                  textButton: 'btnRedirect'.trParams({'route': 'Wallet'}),
                  onTapButton: () async =>
                      Utils.getBackToMain(thenToWallet: true),
                ),
              );
              return null;
            },
          );
        },
      ),
    );
  }

  Future<void> changePage(int index) async {
    if (index != tabIndex.value) {
      tabIndex.value = index;
      bottomNavWidget.value = _bottomNav();
      analyticEvent();
    }
  }

  Widget _bottomNav() {
    if (tabIndex.value == 0) {
      return Obx(() {
        final appFeatures = featWd.value;
        if (appFeatures == null) {
          return const CircularProgressIndicator().center();
        }
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Visibility(
              visible: appFeatures.isActive,
              child: Row(
                children: [
                  Obx(
                    () => Checkbox(
                      value: isSaveAddr.isTrue,
                      onChanged: (val) => isSaveAddr.value = val ?? false,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text('cryptoTransfer.send.saveAddress'.tr),
                ],
              ).padding(horizontal: 8),
            ),
            DefaultSubmitButton(
              noPadding: true,
              onTap: appFeatures.isActive ? () => withdrawCrypto() : null,
              label: 'btnSend'.tr,
            ).padding(
              horizontal: Dimens.horizontalPadding,
              vertical: Dimens.verticalPadding,
            ),
          ],
        );
      });
    }

    return const SizedBox.shrink();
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

  Future<void> onSelectAddress() async {
    await Get.to(
      () => SelectWithdrawalAddressView(
        listAddress: listAddress,
        selectedAddress: selectedAddress.value,
        onSelect: (val) {
          selectedAddress.value = val;

          addressSendCtrl.text = val.address;
          labelSendCtrl.text = val.label;
          networkSelected.value = Tuple2(val.network.id, val.network.name);
        },
      ),
    );
  }

  void onTapMax() {
    amountSendCtrl.text = walletBalanceValue.toString();
  }

  Future<void> getAppFeatures() async {
    isAppFeaturesLoading.value = true;
    final res = await commonRepo.getAppFeaturesAll();
    isAppFeaturesLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        if (iso.value == 'GICT') {
          featDepo.value = r.firstWhere((e) => e.key == 'deposit_gict');
          featWd.value = r.firstWhere((e) => e.key == 'wd_crypto_gict');
        } else if (iso.value == 'WGICT') {
          featDepo.value = r.firstWhere((e) => e.key == 'deposit_wgict');
          featWd.value = r.firstWhere((e) => e.key == 'wd_crypto_wgict');
        }
      },
    );
  }
}
