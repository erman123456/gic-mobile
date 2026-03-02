import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/adjust_config.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/kyc/data/kyc_repository.dart';
import 'package:gic_mobile/pages/kyc/domain/entity/sample_image_entity.dart';
import 'package:gic_mobile/routes/route_group/kyc_routes.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:image_picker/image_picker.dart';

class KycController extends GetxController {
  final idTypeList = <Tuple2<int, String>>[].obs;
  final idType = Rxn<Tuple2<int, String>>();

  final sampleImage = Rxn<SampleImageEntity>();
  final guideId = Rxn<String>();
  final guideSelfie = Rxn<String>();

  final idFormKey = GlobalKey<FormState>();
  final idNumberCtrl = TextEditingController();
  final idNameCtrl = TextEditingController();

  final rejectedMessage = Rxn<String>();

  final idNumberError = Rxn<String>();

  final idPhotoPath = Rxn<String>();

  final canSubmit = false.obs;

  final selfiePhotoPath = Rxn<String>();

  final isSubmittingKyc = false.obs;

  final IKycRepository repo;

  KycController(this.repo);

  @override
  void onInit() {
    getIdTypeList();
    getSampleImage();
    getKycGuide();

    if (UserInfoUtils().kycStatus == formStatusRejected) {
      getKycData();
    }

    idPhotoPath.listen((_) => validateForm());
    idType.listen((_) => validateForm());

    super.onInit();
  }

  Future<void> getIdTypeList() async {
    final res = await repo.getIdentityOptionList();

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        idTypeList.value = r
            .map((e) => Tuple2<int, String>(e.id.toInt(), e.name)) //
            .toList();

        idType.value = idTypeList[0];
      },
    );
  }

  Future<void> getSampleImage() async {
    final res = await repo.getSampleImage();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => sampleImage.value = r,
    );
  }

  Future<void> getKycGuide() async {
    repo.getGuideId().then(
          (value) => value.fold(
            (l) => errorSnackbar(l),
            (r) => guideId.value = r.description,
          ),
        );

    repo.getGuideSelfie().then(
          (value) => value.fold(
            (l) => errorSnackbar(l),
            (r) => guideSelfie.value = r.description,
          ),
        );
  }

  Future<void> getKycData() async {
    final res = await repo.getKyc();

    res.fold(
      (l) => null,
      (r) {
        idType.value = Tuple2(r.identityType.id, r.identityType.name);
        idNumberCtrl.text = r.identityNumber;
        idNameCtrl.text = r.identityName;

        rejectedMessage.value = r.rejectMessage;

        selfiePhotoPath.value = r.selfieImage;
        idPhotoPath.value = r.identityImage;
      },
    );
  }

  Future<void> scanId() async {
    final picker = ImagePicker();
    final photo = await picker.pickImage(
      source: ImageSource.camera,
    );
    final result = photo?.path;
    if (result != null) {
      idPhotoPath.value = result;
    }

    validateForm();
  }

  Future<void> takeSelfie() async {
    final picker = ImagePicker();
    // Front camera kadang work kadang enggak di android 🙃
    // https://github.com/flutter/flutter/issues/55644#issuecomment-691079453
    final photo = await picker.pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.front,
    );
    final result = photo?.path;
    if (result != null) {
      selfiePhotoPath.value = result;
    }

    validateForm();
  }

  void validateForm() {
    canSubmit.value = idType.value != null &&
        idPhotoPath.value != null &&
        selfiePhotoPath.value != null &&
        (idFormKey.currentState?.validate() ?? false);
  }

  Future<void> submitKyc() async {
    validateForm();
    if (canSubmit.isFalse) {
      return errorSnackbar('form.error.notAllFilled'.tr);
    }

    AnalyticsHandler.logEvent(name: 'trc_kyc_submit');
    AdjustGicConfig.logEvent(eventName: 'adj_kyc_submit');

    final idPath =
        GetUtils.isURL(idPhotoPath.value ?? '') ? null : idPhotoPath.value;

    final selfiePath = GetUtils.isURL(selfiePhotoPath.value ?? '')
        ? null
        : selfiePhotoPath.value;

    isSubmittingKyc.value = true;
    final res = await repo.sendKyc(
      identityOption: idType.value?.value1 ?? 0,
      identityNumber: idNumberCtrl.text,
      nameIdentityCard: idNameCtrl.text,
      identityPhotoPath: idPath,
      selfiePhotoPath: selfiePath,
    );
    isSubmittingKyc.value = false;

    res.fold(
      (l) {
        if (l != null) {
          // final dataFail =
          //     KycFailEntity.fromJson(Utils.stringToJson(l.dataFail));
          // idNumberError.value = dataFail.idNumber?.first ?? '';
        }

        errorSnackbar(l?.message);
      },
      (r) => KycRoutes.goToBeingVerified(),
    );
  }
}
