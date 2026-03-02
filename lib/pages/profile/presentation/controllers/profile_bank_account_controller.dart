import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/profile/data/repo/setting_repository.dart';
import 'package:gic_mobile/pages/profile/domain/entity/bank_data_entity.dart';
import 'package:gic_mobile/shared/view/fullscreen_select_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/routes/route_group/profile_routes.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/show_dialog.dart';

class ProfileBankAccountController extends GetxController {
  // form input
  final formKey = GlobalKey<FormState>();
  final bankNumber = TextEditingController();
  final bankCity = TextEditingController();

// form edit
  final idData = RxnString();
  final formKeyEdit = GlobalKey<FormState>();
  final bankNameEdit = TextEditingController();
  final bankNumberEdit = TextEditingController();
  final bankCityEdit = TextEditingController();

  final canSubmit = false.obs;
  final isLoading = false.obs;
  final infoBankKyc = Rxn<String>();

  final listRekening = <BankEntity>[].obs;
  final selectedRekening = Rxn<BankEntity>();

  final userBankAccountList = <BankDataEntity>[].obs;

  final ISettingRepository repo;

  ProfileBankAccountController({required this.repo});

  @override
  void onInit() {
    getUserBankAccountList();
    getInfoBankKyc();
    getBankSelection();

    selectedRekening.listen((_) {
      if (idData.value == null) {
        validateForm();
      } else {
        validateFormEdit();
      }
    });

    super.onInit();
  }

  Future<void> getUserBankAccountList() async {
    final res = await repo.getBankList();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => userBankAccountList.value = r,
    );
  }

  Future<void> getBankSelection() async {
    final res = await repo.getBankSelection();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => listRekening.value = r,
    );
  }

  Future<void> getInfoBankKyc() async {
    final res = await repo.getInfoBankKyc();
    res.fold(
      (l) => null,
      (r) => infoBankKyc.value = r.description,
    );
  }

  Future<void> onTapSelectBank() async {
    Get.to(
      () => FullScreenSelectView<BankEntity>(
        title: 'label.selectAccount'.tr,
        items: listRekening,
        selectedItem: selectedRekening.value,
        itemBuilder: (currItem, isSelected) {
          return ListTile(
            title: Text(currItem.bankName),
            trailing: FullScreenSelectView.showDefaultCheckIcon(
              visible: isSelected,
            ),
            onTap: () {
              selectedRekening.value = currItem;
              Get.back();
            },
          );
        },
        withSearch: true,
        searchPatternMatching: (item, pattern) {
          return item.bankName.toLowerCase().contains(pattern.toLowerCase());
        },
      ),
    );
  }

  void validateForm() {
    final formValid = formKey.currentState?.validate() ?? false;
    canSubmit.value = formValid && selectedRekening.value != null;
  }

  void validateFormEdit() {
    final formValid = formKeyEdit.currentState?.validate() ?? false;
    canSubmit.value = formValid && selectedRekening.value != null;
  }

  Future<void> addBankAccount() async {
    validateForm();
    if (canSubmit.isFalse) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    isLoading.value = true;
    final res = await repo.addBank(
      bankId: selectedRekening.value?.id ?? -1,
      accountNumber: bankNumber.text,
      accountName: UserInfoUtils().fullName!,
      bankCity: bankCity.text,
    );
    res.fold((l) {
      errorSnackbar(l.toString());
      isLoading.value = false;
    }, (r) {
      isLoading.value = false;
      bankNumber.clear();
      bankCity.clear();
      getUserBankAccountList();
      validateForm();
      Get.back();
      successSnackbar('label.successEnteredBank'.tr);
    });
  }

  Future<void> onTapEditBank(String id) async {
    idData.value = id;
    final res = await repo.getBankById(id);

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        selectedRekening.value = r.bank;
        bankNameEdit.text = r.accountName;
        bankNumberEdit.text = r.accountNumber;
        bankCityEdit.text = r.bankCity;
        validateFormEdit();
      },
    );

    ProfileRoutes.goToFormEditAccount();
  }

  Future<void> editBankAccount() async {
    validateFormEdit();
    if (canSubmit.isFalse) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    isLoading.value = true;
    final res = await repo.updateBank(
      id: idData.value ?? '',
      bankId: selectedRekening.value?.id ?? -1,
      accountNumber: bankNumberEdit.text,
      accountName: bankNameEdit.text,
      bankCity: bankCityEdit.text,
    );

    res.fold((l) {
      errorSnackbar(l.toString());
      isLoading.value = false;
    }, (r) {
      isLoading.value = false;
      bankNumberEdit.clear();
      bankCityEdit.clear();
      bankNameEdit.clear();
      idData.value = '';
      getUserBankAccountList();
      validateFormEdit();
      Get.back();
      successSnackbar('label.successEnteredBank'.tr);
    });
  }

  void onTapBtnPopup(Object selectedValue, id) {
    if (selectedValue == 1) {
      getBankSelection();
      onTapEditBank(id);
    } else {
      Get.dialog(
        ShowDialog(
          label1: 'dialog.deleteBankTitle'.tr,
          textColor1: GicColors.black1,
          width: 310,
          height: 170,
          onTap: () => deleteBank(id),
        ),
      );
    }
  }

  Future<void> deleteBank(String id) async {
    await repo.deleteBank(id);
    getUserBankAccountList();
    Get.closeCurrentSnackbar();
    Get.back(closeOverlays: true);
    successSnackbar('label.successDeletedBank'.tr);
  }

  Future<void> onTapAddAccount() async {
    getBankSelection();
    selectedRekening.value = null;
    idData.value = null;
    bankNumber.clear();
    bankCity.clear();
    validateForm();

    ProfileRoutes.goToFormAddBankAccount();
  }
}
