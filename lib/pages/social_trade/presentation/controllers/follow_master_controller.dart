import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_repository.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/create_master_trade_account_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/follow_bill_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/follow_master_data_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/history_following_list_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_detail_entity.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/follow_master/bill_view.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/follow_master/follow_success_view.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/fullscreen_select_view.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/list_select_with_icon.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

import 'master_detail_controller.dart';

class FollowMasterController extends GetxController {
  late String masterId;

  final isLoadingSubmit = false.obs;

  final masterDetail = Rxn<MasterDetailEntity>();

  final serverList = RxList<Tuple2<num, String>>();
  final platformList = RxList<Tuple2<num, String>>();
  final tradeAccList = RxList<CreateMasterTradeAccountEntity>();
  final methodOptionList = RxList<Tuple2<num, String>>();

  static const defaultItemVal = Tuple2<num, String>(-1, '');

  final currServer = defaultItemVal.obs;
  final currPlatform = defaultItemVal.obs;
  final currTradeAcc = Rxn<CreateMasterTradeAccountEntity>();
  final currMethod = Rxn<String>();
  final currMethodOption = defaultItemVal.obs;

  final accFormKey = GlobalKey<FormState>();
  final accNumberCtrl = TextEditingController();
  final accPasswordCtrl = TextEditingController();

  final optionMultipliedFormKey = GlobalKey<FormState>();
  final optionMultipliedByMaster = TextEditingController();
  final optionFixedLot = 0.5.obs;
  final optionRatioFormKey = GlobalKey<FormState>();
  final optionRatioLot = TextEditingController();

  FollowMasterDataEntity? followMasterFormData;

  final followBill = Rxn<FollowBillEntity>();

  final checkBoxSocialTrade = false.obs;

  final checkBoxOnlineMarket = false.obs;

  final isAccNumberAutoFill = false.obs;

  final tncSocialTrade = ''.obs;
  final tradingRules = ''.obs;

  final followInfo = Rxn<String>();

  final ISocialTradeRepository repo;

  FollowMasterController(this.repo);

  @override
  void onInit() {
    followAgainSection();

    masterId = Get.parameters['id'] ?? '';
    if (masterId.isEmpty) {
      Get.back();
      return;
    }

    // klo pk server gic, account number autofill dari select trade account
    currServer.listen((e) {
      isAccNumberAutoFill.value = e.value1 == 1;

      if (isAccNumberAutoFill.value) {
        currPlatform.value = const Tuple2(2, 'MetaTrade 5');
      }

      updateFollowOptionBaseOnServer(e.value1.toInt());
      currMethodOption.value = defaultItemVal;
    });

    currTradeAcc.listen((e) {
      if (isAccNumberAutoFill.value) {
        accNumberCtrl.text = e?.accountNumber.toString() ?? '-';
      }
    });

    getMasterDetail();
    getOptionData();
    getGuideInfo();

    super.onInit();
  }

  void followAgainSection() {
    final item = Get.arguments['item'];
    if (item is HistoryFollowingListEntity) {
      final followerServerId = item.followerServerId;
      final followerAccountNumber = item.followerAccountNumber;
      final followerPlatformId = item.followerPlatformId;
      final followerPlatformName = item.followerPlatformName;
      final masterServer = item.masterServer;
      final masterAccountNumber = item.masterAccountNumber;
      final smFollowMethodName = item.smFollowMethodName;
      final smFollowMethodId = item.smFollowMethodId;
      final followType = item.followType;

      currServer.value = Tuple2<num, String>(followerServerId, masterServer);
      currPlatform.value =
          Tuple2<num, String>(followerPlatformId, followerPlatformName);

      updateFollowOptionBaseOnServer(followerServerId);
      currMethodOption.value =
          Tuple2<num, String>(smFollowMethodId, smFollowMethodName);
      currMethod.value = followType;

      accNumberCtrl.text = masterAccountNumber;
      isAccNumberAutoFill.value = true;
      currTradeAcc.value = CreateMasterTradeAccountEntity(
          accountNumber: int.parse(followerAccountNumber),
          accountType: followerAccountNumber,
          image: '',
          equity: 0,
          balance: 0);
    }
  }

  Future<void> getMasterDetail() async {
    final res = await repo.getMasterDetail(masterId);

    res.fold(
      (l) => errorSnackbar(l),
      (r) => masterDetail.value = r,
    );
  }

  Future<void> getOptionData() async {
    final res = await repo.getOptionData();

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        serverList.value = r.servers.map((e) => Tuple2(e.id, e.name)).toList();
        // harus pilih server dulu baru keluar method option list
        // methodOptionList.value =
        //     r.followMethods.map((e) => Tuple2(e.id, e.name)).toList();
        platformList.value =
            r.platforms.map((e) => Tuple2(e.id, e.name)).toList();
      },
    );

    final resTrade = await repo.getFollowTradeAccount();

    resTrade.fold(
      (l) => errorSnackbar(l),
      (r) => tradeAccList.value = r,
    );
  }

  // Future<void> selectTradeAccount() async {
  //   if (tradeAccList.isEmpty) {
  //     await Get.to(() => const TradeAccountEmpty());
  //     return;
  //   }
  //
  //   Get.to(() => const TraderAccountSelect());
  // }

  Future<void> getGuideInfo() async {
    final res = await repo.getInfoFollow();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => followInfo.value = r.description,
    );
  }

  // update method saat ganti server
  Future<void> updateFollowOptionBaseOnServer(int serverId) async {
    final res = await repo.getFollowOption(serverId: serverId);

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        methodOptionList.value = r.map((e) => Tuple2(e.id, e.name)).toList();
      },
    );
  }

  void validateAndGoToBillView() {
    getPublicFile();

    final server = currServer.value.value1;
    final platform = currPlatform.value.value1;

    final accountNumber = accNumberCtrl.text;
    final accountPassword = accPasswordCtrl.text;

    final followMethod = currMethod.value;
    final followOption = currMethodOption.value.value1;
    final optionMultiply = optionMultipliedByMaster.text;
    final optionFixed = optionFixedLot.value;
    final optionRatio = optionRatioLot.text;

    final isFormValid = accFormKey.currentState?.validate() ?? false;

    if (!isFormValid ||
        server == -1 ||
        platform == -1 ||
        followMethod == null ||
        followOption == -1) {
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

    followMasterFormData = FollowMasterDataEntity(
      platformId: platform,
      serverId: server,
      accountNumber: num.parse(accountNumber),
      accountPassword: accountPassword,
      followType: followMethod,
      followMethodId: followOption,
      masterId: num.parse(masterId),
      followMultiplier: followMultiplier,
      lotSize: lotSize,
      lotPrice: lotPrice,
    );

    getFollowFee();

    Get.to(() => const BillView());
  }

  Future<void> getFollowFee() async {
    final res = await repo.getFollowBill(
      masterId,
      followServerId: currServer.value.value1.toString(),
      accountNumber: accNumberCtrl.text,
    );

    res.fold(
      (l) => errorSnackbar(l),
      (r) => followBill.value = r,
    );
  }

  Future<void> paySubscriptionFee() async {
    if (followMasterFormData == null) {
      errorSnackbar('Data not found');
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_social_trade_follow');

    isLoadingSubmit.value = true;
    final res = await repo.followMaster(followMasterFormData!);
    isLoadingSubmit.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        // refresh follow
        Utils.isControllerRegisteredThen<MasterDetailController>(
          (ctrl) => ctrl.getStatusFollow(),
        );
        Get.to(() => const FollowSuccessView());
        return;
      },
    );
  }

  Future<void> getPublicFile() async {
    final res = await repo.getPublicFile();
    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        tncSocialTrade.value = r.tncSocialTrade;
        tradingRules.value = r.tradingRules;
      },
    );
  }

  void onTapSocialTradeTermShow() {
    Get.to(
      () => TncPdfView(
        title: 't&c.socialTrade2'.tr,
        subtitle: 't&c.socialTrade2'.tr,
        url: tncSocialTrade.value,
      ),
    );
  }

  void onTapOnlineMarketTermShow() {
    Get.to(
      () => TncPdfView(
        title: 't&c.onlineMarket2'.tr,
        subtitle: 't&c.onlineMarket2'.tr,
        url: tradingRules.value,
      ),
    );
  }

  Future<void> onSelectTradeAccount() async {
    Get.to(
      () => FullScreenSelectView<CreateMasterTradeAccountEntity>(
        title: 'label.selectAccount'.tr,
        items: tradeAccList,
        selectedItem: currTradeAcc.value,
        itemBuilder: (currItem, isSelected) {
          return ListSelectWithIcon(
            imageUrl: currItem.image,
            title: "${currItem.accountType} - ${currItem.accountNumber}",
            subtitle: 'Equity: ${currItem.equity.toPriceFormat()} GICT',
            isSelected: isSelected,
            onTap: () {
              currTradeAcc.value = currItem;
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
          });

          final resTrade = await repo.getFollowTradeAccount();

          resTrade.fold(
            (l) => errorSnackbar(l),
            (r) => tradeAccList.value = r,
          );
        },
      ),
    );
  }
}
