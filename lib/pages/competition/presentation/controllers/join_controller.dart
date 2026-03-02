import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/competition/data/competition_repository.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_category_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_trade_account_entity.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/detail_controller.dart';
import 'package:gic_mobile/pages/competition/presentation/views/join/success_join_view.dart';
import 'package:gic_mobile/routes/route_group/competition_routes.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/fullscreen_select_view.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/list_select_with_icon.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class JoinController extends GetxController {
  late String competitionId;

  final competitionTnc = Rxn();

  final categoryLoading = false.obs;
  final categoryList = RxList<CompetitionCategoryEntity>();
  final categoryInfo = Rxn<String>();

  final formKey = GlobalKey<FormState>();
  final canSubmit = false.obs;
  final isLoadingSubmit = false.obs;
  final nicknameCtrl = TextEditingController();
  final userPhotoPath = Rxn<String>();

  final traderAccountList = RxList<CompetitionTradeAccountEntity>();
  final traderAccountSelected = Rxn<CompetitionTradeAccountEntity>();

  final ICompetitionRepository repo;

  JoinController(this.repo);

  @override
  void onInit() {
    competitionId = CompetitionRoutes.getIdCompetition();
    if (competitionId.isEmpty) {
      Get.back(closeOverlays: true);
      return;
    }

    getTnc();
    getCategory();
    getCategoryInfo();
    // getTradeAccount();

    userPhotoPath.listen((_) => checkIfCanSubmit());
    traderAccountSelected.listen((_) => checkIfCanSubmit());

    super.onInit();
  }

  Future<void> getTnc() async {
    final res = await repo.getPublicFile();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => competitionTnc.value = r.tncCompetition,
    );
  }

  Future<void> getCategory() async {
    categoryLoading.value = true;
    final res = await repo.getCategory(competitionId: competitionId);
    categoryLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => categoryList.value = r,
    );
  }

  Future<void> getCategoryInfo() async {
    final res = await repo.getInfoCategory();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => categoryInfo.value = r.description,
    );
  }

  Future<void> getTradeAccount() async {
    final res =
        await repo.getCompetitionTradeAccount(competitionId: competitionId);

    res.fold(
      (l) => errorSnackbar(l),
      (r) => traderAccountList.value = r,
    );
  }

  Future<void> selectPhoto() async {
    await showSelectImageOptionBottomSheetCard(
      onResult: (result) {
        if (result != null) {
          userPhotoPath.value = result;
          Get.back();
        }
      },
    );
  }

  // Future<void> onTapSelectAccountTrade() async {
  //   if (traderAccountList.isEmpty) {
  //     await Get.to(() => const TradeAccountEmpty());
  //     await getTradeAccount();
  //     if (traderAccountList.isNotEmpty) {
  //       Get.to(() => const TraderAccountSelect());
  //     }
  //     return;
  //   }
  //   Get.to(() => const TraderAccountSelect());
  // }

  Future<void> onTapSelectAccountTrade() async {
    Get.to(
      () => FullScreenSelectView<CompetitionTradeAccountEntity>(
        title: 'label.selectAccount'.tr,
        items: traderAccountList,
        selectedItem: traderAccountSelected.value,
        itemBuilder: (currItem, isSelected) {
          return ListSelectWithIcon(
            imageUrl: currItem.image,
            title: "${currItem.accountType} - ${currItem.accountNumber}",
            subtitle: 'Equity: ${(currItem.equity ?? 0).toPriceFormat()} GICT',
            isSelected: isSelected,
            onTap: () {
              traderAccountSelected.value = currItem;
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
          await getTradeAccount();
        },
      ),
    );
  }

  Future<void> onTapShowTerms() async {
    await Get.to(
      () => TncPdfView(
        title: 'Trade Competition',
        url: competitionTnc.value,
      ),
    );
  }

  Future<void> onTapSubmitJoin() async {
    isLoadingSubmit.value = true;
    final res = await repo.joinCompetition(
      nickname: nicknameCtrl.text,
      profileImagePath: userPhotoPath.value ?? '',
      accountNumber:
          traderAccountSelected.value?.accountNumber.toString() ?? '',
      competitionId: competitionId,
    );
    isLoadingSubmit.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        Utils.isControllerRegisteredThen<DetailController>(
          (ctrl) => ctrl.loadData(),
        );

        Get.off(() => const SuccessJoinView());
      },
    );
  }

  void checkIfCanSubmit() {
    final formValid = formKey.currentState?.validate() ?? false;
    final photoIsNotEmpty = userPhotoPath.isNotEmpty ?? false;
    final isTraderAccSelected =
        traderAccountSelected.value?.accountNumber.toString().isNotEmpty ??
            false;

    canSubmit.value = formValid && photoIsNotEmpty && isTraderAccSelected;
  }
}
