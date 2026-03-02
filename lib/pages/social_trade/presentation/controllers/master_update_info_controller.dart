import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_repository.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_detail_entity.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/master_detail_controller.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class MasterUpdateInfoController extends GetxController {
  late String id;

  final isLoading = false.obs;
  final canSubmit = false.obs;

  final detailData = Rxn<MasterDetailEntity>();

  final formKey = GlobalKey<FormState>();
  final accountNameEdit = TextEditingController();
  final accountPasswordEdit = TextEditingController();

  // final chargeEdit = TextEditingController();
  final bioEdit = TextEditingController();
  final photoPath = ''.obs;

  final Rxn<Tuple2<int, String>> optionMethodRecommendation = Rxn();
  late RxList<Tuple2<int, String>> optionMethodRecommendationList =
      <Tuple2<int, String>>[].obs;

  final recommendationFollowMethod = Rxn<String>('Copy');

  final recommendationEquity = TextEditingController();

  final ISocialTradeRepository repo;

  MasterUpdateInfoController(this.repo);

  @override
  void onInit() {
    id = Get.arguments[SocialTradeRoutes.id] ?? '';
    if (id.isEmpty) {
      Get.back();
      return;
    }

    getData();

    super.onInit();
  }

  Future<void> getData() async {
    final res = await repo.getMasterDetail(id);

    res.fold((l) => errorSnackbar(l), (r) {
      detailData.value = r;
      accountNameEdit.text = r.baseData.accountName;
      bioEdit.text = r.baseData.description;
      recommendationEquity.text = r.recommended.followEquity.toString();
      recommendationFollowMethod.value = r.recommended.followMethod;
      optionMethodRecommendation.value = Tuple2(
          r.recommended.followingOption.id, r.recommended.followingOption.name);
      _registerOptionData();
      canSubmit.value = true;
    });
  }

  Future<void> onTapEditMaster() async {
    final formValid = formKey.currentState?.validate() ?? false;
    if (!formValid) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    isLoading.value = true;
    final res = await repo.updateMasterInfo(
      accountName: accountNameEdit.text,
      // followerCharge: double.parse(chargeEdit.text),
      password: accountPasswordEdit.text,
      description: bioEdit.text,
      image: photoPath.value,
      masterId: id,
      recommendedFollowingOption: optionMethodRecommendation.value?.value1 ?? 0,
      recommendedEquity: int.parse(recommendationEquity.text),
      recommendedFollowMethod: recommendationFollowMethod.value ?? '',
    );
    isLoading.value = false;
    res.fold((l) => errorSnackbar(l), (r) {
      Get.back();
      successSnackbar('label.updateSuccess'.tr);
      Utils.isControllerRegisteredThen<MasterDetailController>(
        (ctrl) => ctrl.getData(),
      );
    });
  }

  void validateForm() {
    final formValid = formKey.currentState?.validate() ?? false;
    if (formValid) {
      canSubmit.value = true;
    }
  }

  Future<void> changeImageByGallery() async {
    await showSelectImageOptionBottomSheetCard(
      onResult: (result) {
        if (result != null) {
          photoPath.value = result;
        }
      },
    );
  }

  Future<void> _registerOptionData() async {
    final res = await repo.getOptionData();
    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        for (final item in r.followMethods) {
          optionMethodRecommendationList.add(Tuple2(item.id, item.name));
        }
      },
    );
  }
}
