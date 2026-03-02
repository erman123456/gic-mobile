import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/kyc/data/kyc_repository.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class KycPreviewController extends GetxController {
  final idTypeList = RxList<Tuple2<int, String>>();
  final idType = Rxn<Tuple2<int, String>>();

  final idNumberCtrl = TextEditingController();
  final idNameCtrl = TextEditingController();

  final selfieUrl = ''.obs;
  final identityUrl = ''.obs;

  final IKycRepository repo;

  KycPreviewController(this.repo);

  @override
  void onInit() {
    getIdTypeList();

    super.onInit();
  }

  Future<void> getIdTypeList() async {
    final res = await repo.getIdentityOptionList();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => idTypeList.value = r
          .map((e) => Tuple2<int, String>(e.id.toInt(), e.name)) //
          .toList(),
    );

    getKycData();
  }

  Future<void> getKycData() async {
    final res = await repo.getKyc();

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        idType.value = Tuple2(r.identityType.id, r.identityType.name);
        idNumberCtrl.text = r.identityNumber;
        idNameCtrl.text = r.identityName;

        selfieUrl.value = r.selfieImage;
        identityUrl.value = r.identityImage;
      },
    );
  }
}
