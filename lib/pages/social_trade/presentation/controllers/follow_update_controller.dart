import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_repository.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/status_follow_entity.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/following_list_controller.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class FollowUpdateController extends GetxController {
  late String id;
  late String masterId;

  final statusFollowData = Rxn<StatusFollowEntity>();

  static const defaultItemVal = Tuple2<num, String>(-1, '');

  final currMethod = Rxn<String>();

  final currMethodOption = defaultItemVal.obs;
  final methodOptionList = RxList<Tuple2<num, String>>();

  final optionMultipliedFormKey = GlobalKey<FormState>();
  final optionMultipliedByMaster = TextEditingController();
  final optionFixedLot = 0.5.obs;
  final optionRatioFormKey = GlobalKey<FormState>();
  final optionRatioLot = TextEditingController();

  final isLoading = false.obs;

  final ISocialTradeRepository repo;

  FollowUpdateController(this.repo);

  @override
  void onInit() {
    id = Get.arguments['id'] ?? '';
    masterId = Get.arguments['masterId'] ?? '';
    if (id.isEmpty) {
      Get.back();
      return;
    }

    //   getOptionData(),
    getStatusFollow();

    super.onInit();
  }

  // update method saat ganti server
  Future<void> updateFollowOptionBaseOnServer(int serverId) async {
    currMethodOption.value = defaultItemVal;
    final res = await repo.getFollowOption(serverId: serverId);

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        methodOptionList.value = r.map((e) => Tuple2(e.id, e.name)).toList();
      },
    );
  }

  Future<void> getStatusFollow() async {
    final res = await repo.getUpdateFollowDetail(id);

    res.fold(
      (l) => errorSnackbar(l),
      (r) async {
        statusFollowData.value = r;

        await updateFollowOptionBaseOnServer(r.followerServerId ?? -1);

        currMethod.value = r.followType;
        currMethodOption.value =
            methodOptionList.firstWhere((e) => e.value1 == r.followMethodId);

        final lotSize = r.lotSize?.toDouble() ?? 0;

        optionMultipliedByMaster.text = r.followMultiplier.toString();
        optionFixedLot.value = lotSize == 0 ? 0.5 : lotSize;
        optionRatioLot.text = r.lotPrice.toString();
      },
    );
  }

  Future<void> updateFollowMethod() async {
    final followMethod = currMethod.value;
    final followOption = currMethodOption.value.value1;
    final optionMultiply = optionMultipliedByMaster.text;
    final optionFixed = optionFixedLot.value;
    final optionRatio = optionRatioLot.text;

    if (followMethod == null || followOption == -1) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    if (followOption == 2 &&
        !(optionMultipliedFormKey.currentState?.validate() ?? false)) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    if (followOption == 4 &&
        !(optionRatioFormKey.currentState?.validate() ?? false)) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    final followMultiplier = followOption == 2 ? num.parse(optionMultiply) : 0;
    final lotSize = followOption == 3 ? optionFixed : 0;
    final lotPrice = followOption == 4 ? num.parse(optionRatio) : 0;
    isLoading.value = true;
    final res = await repo.updateFollowMethod(
      followMethodId: followOption.toInt(),
      masterId: int.tryParse(masterId) ?? -1,
      followType: followMethod,
      lotPrice: lotPrice,
      lotSize: lotSize,
      followMultiplayer: followMultiplier,
    );
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        Get.back();
        successSnackbar("label.masterFollowedUpdate.success".tr);
        Utils.isControllerRegisteredThen<FollowingListController>(
          (ctrl) => ctrl.getList(),
        );
      },
    );
  }
}
