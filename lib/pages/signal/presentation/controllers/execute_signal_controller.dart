import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/pages/signal/data/signal_repo.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_entity.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/view/fullscreen_select_view.dart';
import 'package:gic_mobile/shared/widget/list_select_with_icon.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/create_master_trade_account_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/views/execute_signal/execute_trade_dialog.dart';

class ExecuteSignalController extends GetxController {
  late String id;

  final canSubmit = false.obs;
  final isLoadingSubmit = false.obs;
  final isLoading = false.obs;
  final formKey = GlobalKey<FormState>();
  final openPositionCtrl = TextEditingController();
  final takeProfitCtrl = TextEditingController();
  final stopLossCtrl = TextEditingController();
  final volumeCtrl = TextEditingController();
  final tradeAccList = RxList<CreateMasterTradeAccountEntity>();
  final traderAccountSelected = Rxn<CreateMasterTradeAccountEntity>();

  final detailPost = Rxn<PostEntityItem>();

  final ISignalRepository repo;

  ExecuteSignalController(this.repo);

  @override
  void onInit() {
    id = SignalRoutes.getIdPost() ?? '';
    if (id.isEmpty) {
      Get.back();
      return;
    }
    getAccountTradeList();
    getDetail();

    super.onInit();
  }

  void validateForm() {
    final formValid = formKey.currentState?.validate() ?? false;
    canSubmit.value = formValid;
  }

  Future<void> getDetail() async {
    isLoading.value = true;
    final res = await repo.getPost(id: int.tryParse(id) ?? -1);
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        detailPost.value = r;

        openPositionCtrl.text = r.signalOpenPosition.toString();
        stopLossCtrl.text = r.signalStopLoss.toString();
        takeProfitCtrl.text = r.signalTakeProfit.toString();
      },
    );
  }

  Future<void> btnExecuteSignal() async {
    validateForm();
    if (traderAccountSelected.value == null || canSubmit.isFalse) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    Get.dialog(const ExecuteTradeDialog());
  }

  Future<void> executeSignal() async {
    AnalyticsHandler.logEvent(name: 'trc_gic_signal_eksekusi');

    isLoadingSubmit.value = true;
    final res = await repo.sendExecuteSignal(
      signalPostId: id,
      signalPairId: detailPost.value?.signalPair.id ?? 0,
      signalTypeId: detailPost.value?.signalType.id ?? 0,
      accountNumber: traderAccountSelected.value?.accountNumber ?? -1,
      openPosition: double.tryParse(openPositionCtrl.text) ?? -1,
      closePrice: double.tryParse(takeProfitCtrl.text) ?? -1,
      stopLoss: double.tryParse(stopLossCtrl.text) ?? -1,
      volume: double.tryParse(volumeCtrl.text) ?? -1,
    );
    isLoadingSubmit.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) async {
        Get.off(
          () => TaskSuccessView(
            appBarTitle: 'Execute Signal'.tr,
            iconPath: Assets.panaIllustBusinessDeal,
            isPngImage: true,
            disableBackButton: true,
            text1: 'signal.execute.success.title'.tr,
            text2: 'signal.execute.success.subTitle'.tr,
            textButton: 'btnRedirect'.trParams({
              'route': 'Signal',
            }),
            onTapButton: () =>
                Get.until(ModalRoute.withName(SignalRoutes.main)),
          ),
        );
      },
    );
  }

  Future<void> getAccountTradeList() async {
    final resTrade = await repo.getFollowTradeAccount();
    resTrade.fold(
      (l) => errorSnackbar(l),
      (r) => tradeAccList.value = r,
    );
  }

  Future<void> onTapSelectAccountTrade() async {
    Get.to(
      () => FullScreenSelectView<CreateMasterTradeAccountEntity>(
        title: 'label.selectAccount'.tr,
        items: tradeAccList,
        selectedItem: traderAccountSelected.value,
        itemBuilder: (currItem, isSelected) {
          return ListSelectWithIcon(
            imageUrl: currItem.image,
            title: "${currItem.accountType} - ${currItem.accountNumber}",
            subtitle: 'Equity: ${currItem.equity.toPriceFormat()} GICT',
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

          await getAccountTradeList();
        },
      ),
    );
  }
}
