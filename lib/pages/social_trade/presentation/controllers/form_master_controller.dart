import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_repository.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/create_master_trade_account_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/option_data_entity.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/manage_master/fee_type_method_view.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/view/fullscreen_select_view.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/list_select_with_icon.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class FormMasterController extends GetxController {
  final canSubmit = false.obs;
  final canNextPage = false.obs;
  final isLoading = false.obs;

  final formKey = GlobalKey<FormState>();
  final accountName = TextEditingController();
  final accountNumber = TextEditingController();
  final recommendationEquity = TextEditingController();
  final password = TextEditingController();
  final bio = TextEditingController();
  final followerCharge = TextEditingController();

  final isGicAccountLive = false.obs;
  final isMt5Only = false.obs;

  final photoPath = ''.obs;
  final accountNumberValidation = false.obs;

  final tncSocialTrade = ''.obs;

  final serverList = RxList<MtServerEntity>();
  final Rxn<Tuple2<int, String>> serverSelection = Rxn();
  late RxList<Tuple2<int, String>> serverSelectionList =
      <Tuple2<int, String>>[].obs;

  final Rxn<Tuple2<int, String>> platformSelection = Rxn();
  late RxList<Tuple2<int, String>> platformSelectionList =
      <Tuple2<int, String>>[].obs;

  final Rxn<Tuple2<int, String>> optionMethodRecommendation = Rxn();
  late RxList<Tuple2<int, String>> optionMethodRecommendationList =
      <Tuple2<int, String>>[].obs;

  // final Rxn<Tuple2<int, String>> traderAccountSelection = Rxn();
  // late RxList<Tuple2<int, String>> traderAccountSelectionList =
  //     <Tuple2<int, String>>[].obs;

  final Rxn<CreateMasterTradeAccountEntity> traderAccountSelection = Rxn();
  late RxList<CreateMasterTradeAccountEntity> traderAccountSelectionList =
      <CreateMasterTradeAccountEntity>[].obs;

  // Fee Type Method View
  final formKeyFollowFee = GlobalKey<FormState>();

  final feeTypeTab = 0.obs;
  final masterShareValue = 40.0.obs;
  final followerShareValue = 60.0.obs;

  final createProfitSharingInfo = Rxn<String>();
  final createMonthlyInfo = Rxn<String>();
  final recommendationFollowMethod = Rxn<String>('copy');

  final ISocialTradeRepository repo;

  FormMasterController(this.repo);

  @override
  void onInit() {
    _registerOptionData();
    _traderAccount();
    _getPublicFile();
    _getGuideInfo();

    // klo pk server gic, account number autofill dari select trade account
    serverSelection.listen((e) {
      if (e == null) {
        return;
      }

      final currServer = serverList.firstWhere((item) => item.id == e.value1);

      isGicAccountLive.value = currServer.isGicServer;
      isMt5Only.value = currServer.isOnlyMt5;
      accountNumberValidation.value = isGicAccountLive.isTrue;

      if (isMt5Only.isTrue) {
        platformSelection.value = const Tuple2(2, 'MetaTrade 5');
      } else {
        platformSelection.value = Tuple2(0, 'btnSelect'.tr);
      }
    });

    photoPath.listen((_) {
      validateForm();
    });

    super.onInit();
  }

  Future<void> _getGuideInfo() async {
    final res = await repo.getInfoCreateProfitSharing();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => createProfitSharingInfo.value = r.description,
    );

    final resMonthly = await repo.getInfoCreateMonthly();
    resMonthly.fold(
      (l) => errorSnackbar(l),
      (r) => createMonthlyInfo.value = r.description,
    );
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
        serverList.value = r.servers;

        for (final item in r.servers) {
          serverSelectionList.add(Tuple2(item.id, item.name));
        }
        for (final item in r.platforms) {
          platformSelectionList.add(Tuple2(item.id, item.name));
        }
        for (final item in r.followMethods) {
          optionMethodRecommendationList.add(Tuple2(item.id, item.name));
        }
      },
    );
  }

  Future<void> _traderAccount() async {
    final res = await repo.getCreateMasterTradeAccount();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => traderAccountSelectionList.value = r,
    );
  }

  Future<void> onTapSelectAccountTrade() async {
    Get.to(
      () => FullScreenSelectView<CreateMasterTradeAccountEntity>(
        title: 'label.selectAccount'.tr,
        items: traderAccountSelectionList,
        selectedItem: traderAccountSelection.value,
        itemBuilder: (currItem, isSelected) {
          return ListSelectWithIcon(
            imageUrl: currItem.image,
            title: "${currItem.accountType} - ${currItem.accountNumber}",
            subtitle: 'Equity: ${currItem.equity.toPriceFormat()} GICT',
            isSelected: isSelected,
            onTap: () {
              traderAccountSelection.value = currItem;
              Get.back();
            },
          );
        },
        emptyListBtnLabel: 'btnCreateTradeAccount'.tr,
        emptyListTitle: 'gicTrade.nothing.title'.tr,
        emptyListSubtitle: 'gicTrade.nothing.subTitle'.tr,
        emptyListSvgAsset: Assets.panaIllustInvestmentData,
        emptyListBtnOnTap: () async {
          await UserInfoUtils().nextUserJourney(
            journeyCompleteCallback: () async {
              await GicTradeRoutes.goToRequest();
            },
          );

          await _traderAccount();
        },
      ),
    );
  }

  Future<void> _getPublicFile() async {
    final res = await repo.getPublicFile();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => tncSocialTrade.value = r.tncSocialTrade,
    );
  }

  Future<void> onTapTerm() async {
    Get.to(
      () => TncPdfView(
        title: 't&c.socialTrade2'.tr,
        subtitle: 't&c.socialTrade2'.tr,
        url: tncSocialTrade.value,
      ),
    );
  }

  Future<void> onTapNextPage() async {
    feeTypeTab.value = 0;
    if (isGicAccountLive.isFalse) {
      feeTypeTab.value = 1;
    }
    await Get.to(const FeeTypeMethodView());
  }

  void validateForm() {
    final formValid = formKey.currentState?.validate() ?? false;
    canNextPage.value = formValid &&
        serverSelection.value != null &&
        platformSelection.value != null &&
        photoPath.isNotEmpty;
  }

  void validateFeeTypeForm() {
    canSubmit.value = canNextPage.value &&
        (formKeyFollowFee.currentState?.validate() ?? false);
  }

  Future<void> registerManageMaster() async {
    final accountNumberResult = accountNumberValidation.value
        ? traderAccountSelection.value?.accountNumber ?? -1
        : int.parse(accountNumber.text);

    final formValid = formKey.currentState?.validate() ?? false;
    if (!formValid ||
        serverSelection.value == null ||
        platformSelection.value == null) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    if (feeTypeTab.value == 0 && !isGicAccountLive.value) {
      return;
    }

    double? profitSharingValue;
    int followFeeTypeId = 1;

    // if profit sharing
    if (feeTypeTab.value == 0) {
      profitSharingValue = masterShareValue.value;
      followFeeTypeId = 2;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_social_trade_add_master');

    isLoading.value = true;
    final res = await repo.registerManageMasterV2(
      platFormId: platformSelection.value?.value1 ?? 0,
      serverId: serverSelection.value?.value1 ?? 0,
      accountName: accountName.text,
      accountNumber: accountNumberResult,
      accountPassword: password.text,
      description: bio.text,
      followerCharge: followerCharge.text,
      image: photoPath.value,
      followFeeTypeId: followFeeTypeId,
      recommendedFollowingOption: optionMethodRecommendation.value?.value1 ?? 0,
      recommendedEquity: int.parse(recommendationEquity.text),
      recommendedFollowMethod: recommendationFollowMethod.value ?? '',
      profitSharingPercentage: profitSharingValue,
    );
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l.toString()),
      (r) {
        Get.back(result: true);
        Get.back(result: true);
      },
    );
  }
}
