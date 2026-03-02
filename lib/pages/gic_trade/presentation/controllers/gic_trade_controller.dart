import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/pages/common/entity/option_date_filter_entity.dart';
import 'package:gic_mobile/pages/common/repository/common_repository.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/activity_profile_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/get_accounts_list_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_history_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_open_trade_entity.dart';
import 'package:gic_mobile/pages/gic_trade/data/gic_trade_repository.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/request_type_list_entity.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/services/language_service.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/show_dialog.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:jiffy/jiffy.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class GicTradeController extends GetxController {
  final formKeyPc = GlobalKey<FormState>();
  final promoCodeCtrl = TextEditingController();

  final openTradeRefreshCtrl = RefreshController();
  final historyGicTradeRefreshCtrl = RefreshController();

  final formKey = GlobalKey<FormState>();
  final reasonCtrl = TextEditingController();

  final accountSelection = ''.obs;
  final unlockButtonAdd = false.obs;
  final unlockButtonPromoAccount = false.obs;

  final isLoading = false.obs;
  final isShimmer = true.obs;
  final checkBoxPc = false.obs;
  final checkBoxMm1 = false.obs;
  final checkBoxMm2 = false.obs;
  final checkBoxTrading1 = false.obs;
  final buttonUnlockPc = false.obs;
  final buttonUnlockTrading = false.obs;
  final buttonUnlockMm = false.obs;
  int openTradePage = 1;
  final _userInfo = UserInfoUtils();

  int historyPage = 1;

  final promoCashbackDeposit = ''.obs;
  final tradingRules = ''.obs;
  final turnOffOn = false.obs;

// getAccountList
  final accountsList = <GetAccountsListEntity>[].obs;

// requestType
  final requestType = <RequestTypeListEntity>[].obs;

  final loginNumber = ''.obs;
  final margin = 0.0.obs;
  final balance = 0.0.obs;
  final equity = 0.0.obs;
  final marginFree = 0.0.obs;
  final marginLevel = 0.0.obs;
  final type = ''.obs;
  final typeIdAccount = 0.obs;
  final comment = ''.obs;
  final server = ''.obs;
  final serverId = 0.obs;
  final accessPoint = ''.obs;
  final leverage = ''.obs;
  final description = ''.obs;
  final profit = 0.0.obs;
  final totalProfit = 0.0.obs;
  final isPlDisable = false.obs;
  final isMmConnectDisable = true.obs;
  final isMmConnect = false.obs;
  final mmConnectDescription = ''.obs;
  final mmConnectStatus = ''.obs;

  final openTrade = RxList<GicTradeOpenTradeItemEntity>();
  final historyTrade = RxList<GicTradeHistoryItemEntity>();

  final firstName = ''.obs;
  final accountTypeId = 0.obs;

  final optionDateFilter = RxList<OptionDateFilterEntity>();
  final activityItem = Rxn<ActivityProfileEntity>();
  final dateFilterSelected = 1.obs;
  final startDateFilter = Jiffy().subtract(months: 1).dateTime.obs;
  final endDateFilter = Jiffy().dateTime.obs;
  final activityShimmer = false.obs;

  final IGicTradeRepository gicTradeRepo;
  final ICommonRepository commonRepo;

  GicTradeController(this.gicTradeRepo, this.commonRepo);

  @override
  void onInit() {
    AnalyticsHandler.logEvent(name: 'trc_gic_trade');

    getPublicFile();
    getDataUserInfo();
    getAccountsVoid();

    super.onInit();
  }

  void validationMm() {
    buttonUnlockMm.value = checkBoxMm1.value;
  }

  void onChangeCheckBoxMm1() {
    if (checkBoxMm1.value) {
      checkBoxMm1.value = false;
    } else {
      checkBoxMm1.value = true;
    }
    validationMm();
  }

// Set Request Promo Code
  void validateFormPc(String value) {
    if (value.isEmpty || checkBoxPc.value == false) {
      buttonUnlockPc.value = false;
    } else {
      buttonUnlockPc.value = true;
    }
  }

  void validationPc() {
    buttonUnlockPc.value = checkBoxPc.value && promoCodeCtrl.text != '';
  }

  void onChangeCheckBoxPc() {
    if (checkBoxPc.value) {
      checkBoxPc.value = false;
    } else {
      checkBoxPc.value = true;
    }
    validationPc();
  }

// Set Request Trading
  void validationTrading() {
    buttonUnlockTrading.value = checkBoxTrading1.value;
  }

  void onChangeCheckBoxTrading() {
    if (checkBoxTrading1.value) {
      checkBoxTrading1.value = false;
    } else {
      checkBoxTrading1.value = true;
    }
    validationTrading();
  }

// API Implement
// get profile info
  Future<void> getDataUserInfo() async {
    await UserInfoUtils().updateLocalUserInfo();
    firstName.value = UserInfoUtils().firstName ?? '';
  }

// get account list
  Future<void> getAccountsVoid() async {
    final res = await gicTradeRepo.getAccounts();
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      accountsList.value = r;

      // CHECK LIST NOT EMPTY
      if (r.isNotEmpty) {
        // default detail account
        final loginNumber = r[0].accountNumber.toString();
        final typeId = r[0].typeId;
        onTapAccountDetails(loginNumber, typeId);
        // end default detail account
      }
    });
    isShimmer.value = false;
  }

// get account list
  Future<void> _requestType() async {
    final res = await gicTradeRepo.getRequestType();
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      requestType.value = r;
    });
    isShimmer.value = false;
  }

// get account list
  Future<void> onTapAccountDetails(String loginNumberId, int typeId) async {
    final res = await gicTradeRepo.getAccountDetails(
      loginNumber: loginNumberId,
      typeId: typeId,
    );
    res.fold((l) {
      errorSnackbar(l?.message);
    }, (r) {
      loginNumber.value = r.loginNumber;
      margin.value = r.margin.toDouble();
      balance.value = r.balance.toDouble();
      equity.value = r.equity.toDouble();
      marginFree.value = r.marginFree.toDouble();
      marginLevel.value = r.marginLevel.toDouble();
      type.value = r.type;
      typeIdAccount.value = r.typeId;
      comment.value = r.comment;
      server.value = r.server;
      serverId.value = r.serverId;
      leverage.value = r.leverage;
      description.value = r.description;
      accessPoint.value = r.comment;
      profit.value = r.profit.toDouble();
      totalProfit.value = r.totalProfit.toDouble();
      isPlDisable.value = r.isPlDisable;
      isMmConnect.value = r.isMmConnect;
      isMmConnectDisable.value = r.isMmConnectDisable;
      mmConnectStatus.value = r.mmConnectStatus;
      mmConnectDescription.value = r.mmConnectDescription;

      // GET TAB Detail
      Future.wait([
        refreshOpenTrade(),
        refreshHistoryList(),
        getActivityProfile(),
        getOptionDateFilter(),
      ]).then((value) => isShimmer.value = false);
    });
  }

// requestLiveAccount
  Future<void> requestLiveAccount(String name) async {
    isLoading.value = true;
    final res =
        await gicTradeRepo.requestLiveAccount(accountType: accountTypeId.value);
    res.fold((l) {
      errorSnackbar(l.toString());
    }, (r) {
      // Get.toNamed(Routes.gicTrade + Routes.requestAccountVerification,
      //     arguments: 'Request $name');
      // GicTradeRoutes.goToRequestAccountVerification('Request $name');
      Get.to(
        () => TaskSuccessView(
          appBarTitle: 'Request $name',
          iconPath: Assets.panaIllustStartupLife,
          isPngImage: true,
          text1: '$name ${'label.succeed'.tr}',
          text2: 'requestAccount.verification.subTitle'.tr,
          textButton: 'btnBackToGicTrade'.tr,
          onTapButton: () {
            getAccountsVoid();
            Get.until(ModalRoute.withName(GicTradeRoutes.main));
          },
        ),
      );
    });
    isLoading.value = false;

    checkBoxMm1.value = false;
    checkBoxMm2.value = false;
    checkBoxTrading1.value = false;
    buttonUnlockPc.value = false;
    buttonUnlockMm.value = false;
  }

// resetPassword
  Future<void> resetPassword() async {
    Get.back();
    isLoading.value = true;
    final res = await gicTradeRepo.resetPassword(
        accountNumber: loginNumber.value,
        typeId: typeIdAccount.value,
        serverId: serverId.value);
    res.fold((l) {
      errorSnackbar(l.toString());
    }, (r) async {
      onTapAccountDetails(loginNumber.value, serverId.value);
      // Get.to(const ResetPasswordVerificationView());
      Get.to(
        () => TaskSuccessView(
          appBarTitle: 'message.resetPasswordSuccess'.tr,
          iconPath: Assets.panaIllustStartupLife,
          isPngImage: true,
          text1: 'message.resetPasswordSuccess'.tr,
          text2:
              '${'gicTrade.resetPassword.verification.subTitle1'.tr} ($loginNumber) ${'gicTrade.resetPassword.verification.subTitle2'.tr}',
          textButton: 'label.back'.tr,
          onTapButton: () =>
              Get.until(ModalRoute.withName(GicTradeRoutes.main)),
        ),
      );
    });
    isLoading.value = false;
  }

// Redirect to gicTradeView
  void backToGicTrade() {
    Get.back();
    Get.back();
  }

// changeStatus
  Future<void> changeStatus() async {
    final res =
        await gicTradeRepo.changeMmAttachStatus(accountNumber: loginNumber.value);
    Get.back();
    res.fold((l) {
      errorSnackbar(l.toString());
    }, (r) {
      successSnackbar('message.changeStatus'.tr);
      onTapAccountDetails(loginNumber.value, serverId.value);
    });
  }

// requestDemoAccount
  Future<void> requestDemoAccount(String name) async {
    isLoading.value = true;
    final res = await gicTradeRepo.requestDemoAccount();
    res.fold((l) {
      errorSnackbar(l.toString());
    }, (r) {
      // Get.toNamed(Routes.gicTrade + Routes.requestAccountVerification,
      //     arguments: 'Request $name');
      // GicTradeRoutes.goToRequestAccountVerification('Request $name');
      Get.to(
        () => TaskSuccessView(
          appBarTitle: 'Request $name',
          iconPath: Assets.panaIllustStartupLife,
          isPngImage: true,
          text1: '$name ${'label.succeed'.tr}',
          text2: 'requestAccount.verification.subTitle'.tr,
          textButton: 'btnBackToGicTrade'.tr,
          onTapButton: () {
            getAccountsVoid();
            Get.until(ModalRoute.withName(GicTradeRoutes.main));
          },
        ),
      );
    });
    isLoading.value = false;
  }

  Future<void> refreshOpenTrade() async {
    openTradePage = 1;
    openTrade.clear();
    await loadOpenTradeList();
    openTradeRefreshCtrl.refreshCompleted();
  }

  Future<void> loadOpenTradeList() async {
    final res = await gicTradeRepo.getOpenTradeList(
      accountNumber: loginNumber.value,
      typeId: serverId.value,
      page: openTradePage,
    );
    res.fold(
      (l) => openTradeRefreshCtrl.loadFailed(),
      (r) {
        if (r.records.isEmpty) {
          openTradeRefreshCtrl.loadNoData();
          return;
        }

        openTrade.addAll(r.records);
        openTradeRefreshCtrl.loadComplete();
        openTradePage++;
      },
    );
  }

  Future<void> refreshHistoryList() async {
    historyPage = 1;
    historyTrade.clear();
    await loadHistoryTradeList();
    historyGicTradeRefreshCtrl.refreshCompleted();
  }

  Future<void> loadHistoryTradeList() async {
    final res = await gicTradeRepo.getHistoryTradeList(
      accountNumber: loginNumber.value,
      typeId: serverId.value,
      page: historyPage,
      dateFilter: dateFilterSelected.value,
      startDate: dateFilterSelected.value == 4
          ? Jiffy(startDateFilter.value).format('y-MM-dd')
          : "",
      endDate: dateFilterSelected.value == 4
          ? Jiffy(endDateFilter.value).format('y-MM-dd')
          : "",
    );
    res.fold(
      (l) => historyGicTradeRefreshCtrl.loadFailed(),
      (r) {
        if (r.records.isEmpty) {
          historyGicTradeRefreshCtrl.loadNoData();
          return;
        }

        historyTrade.addAll(r.records);
        historyGicTradeRefreshCtrl.loadComplete();
        historyPage++;
      },
    );
  }

// requestPromoAccount
  Future<void> requestPromoAccount(String name) async {
    final formValid = formKeyPc.currentState?.validate() ?? false;
    if (!formValid) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }
    isLoading.value = true;
    final res =
        await gicTradeRepo.requestPromoAccount(promoCode: promoCodeCtrl.text);
    res.fold((l) {
      errorSnackbar(l.toString());
    }, (r) {
      promoCodeCtrl.clear();
      // Get.toNamed(Routes.gicTrade + Routes.requestAccountVerification,
      //     arguments: 'Request $name');
      // GicTradeRoutes.goToRequestAccountVerification('Request $name');
      Get.to(
        () => TaskSuccessView(
          appBarTitle: 'Request $name',
          iconPath: Assets.panaIllustStartupLife,
          isPngImage: true,
          text1: '$name ${'label.succeed'.tr}',
          text2: 'requestAccount.verification.subTitle'.tr,
          textButton: 'btnBackToGicTrade'.tr,
          onTapButton: () {
            getAccountsVoid();
            Get.until(ModalRoute.withName(GicTradeRoutes.main));
          },
        ),
      );
    });
    isLoading.value = false;
    unlockButtonPromoAccount.value = false;
    buttonUnlockPc.value = false;
  }

// end requestPromoAccount
// End API Implement

  void onTapDetail() {
    errorSnackbar('onProgress');
  }

  Future<void> switchOffOn(val) async {
    final labelOnOff =
        isMmConnect.value ? 'label.turnOff'.tr : 'label.turnOn'.tr;

    Get.dialog(
      ShowDialog(
        labelTitle: 'gicTrade.dialog.title'.trParams({
          'intent': labelOnOff,
        }),
        label2: 'gicTrade.dialog.subTitle'.tr,
        width: 200,
        height: 230,
        onTap: () => changeStatus(),
      ),
    );
    turnOffOn.value = val ?? false;
  }

  void onTapAddAccount() {
    // Get.toNamed(Routes.gicTrade + Routes.addAccountGicTrade);
    GicTradeRoutes.goToAddAccount();
  }

  void onTapTermShow() {
    Get.to(
      TncPdfView(
          title: 'requestTradingAccount.term2'.tr,
          url: promoCashbackDeposit.value),
    );
  }

  Future<void> onTapBtnPopupMenu() async {
    await _requestType();
    GicTradeRoutes.goToAddAccount();
  }

  void onTapRequestListAccount(int id, String name) {
    if (id == 1) {
      // "Akun Trading"
      if (_userInfo.kycStatus == 2) {
        accountTypeId.value = id;
        // Get.toNamed(
        //   Routes.gicTrade + Routes.requestTradingAccount,
        //   arguments: name,
        // );
        // GicTradeRoutes.goToRequestAccountVerification(name);
        Get.to(
          () => TaskSuccessView(
            appBarTitle: 'Request $name',
            iconPath: Assets.panaIllustStartupLife,
            isPngImage: true,
            text1: '$name ${'label.succeed'.tr}',
            text2: 'requestAccount.verification.subTitle'.tr,
            textButton: 'btnBackToGicTrade'.tr,
            onTapButton: () {
              getAccountsVoid();
              Get.until(ModalRoute.withName(GicTradeRoutes.main));
            },
          ),
        );
      } else {
        return errorSnackbar('gicTrade.kycNotVerified'.tr);
      }

      unlockButtonAdd.value = false;
      for (int i = 0; i < requestType.length; i++) {
        requestType[i].isTrue.value = false; // update data;
      }
    } else if (id == 2) {
      if (_userInfo.kycStatus == 2) {
        // "Akun Market maker"
        accountTypeId.value = id;
        // Get.toNamed(
        //   Routes.gicTrade + Routes.requestMarketMakerAccount,
        //   arguments: name,
        // );

        GicTradeRoutes.goToRequestMarketMakerAccount(name);
      } else {
        return errorSnackbar('gicTrade.kycNotVerified'.tr);
      }

      unlockButtonAdd.value = false;
      for (int i = 0; i < requestType.length; i++) {
        requestType[i].isTrue.value = false; // update data;
      }
    } else if (id == 3) {
      // "Akun Demo Trading"
      unlockButtonAdd.value = true;
      final indexRek = requestType.indexWhere((element) => element.id == id);
      //change language in SettingView
      accountSelection.value = requestType[indexRek].name;

      for (int i = 0; i < requestType.length; i++) {
        if (indexRek == i) {
          requestType[indexRek].isTrue.value = true; // update data;
        } else {
          requestType[i].isTrue.value = false; // update data;
        }
      }
    } else if (id == 4) {
      // "Akun Demo Kompetisi"
      errorSnackbar('gicTrade.noCompetitionYet'.tr);

      unlockButtonAdd.value = false;
      for (int i = 0; i < requestType.length; i++) {
        requestType[i].isTrue.value = false; // update data;
      }
    } else {
      // "Akun Promo"
      // Get.toNamed(
      //   Routes.gicTrade + Routes.requestPromoAccount,
      //   arguments: name,
      // );
      GicTradeRoutes.goToRequestPromoAccount(name);

      unlockButtonAdd.value = false;
      for (int i = 0; i < requestType.length; i++) {
        requestType[i].isTrue.value = false; // update data;
      }
    }
  }

  Future<void> getPublicFile() async {
    final res = await gicTradeRepo.getPublicFile();
    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        promoCashbackDeposit.value = r.promoCashbackDeposit;
        tradingRules.value = r.tradingRules;
      },
    );
  }

  Future<void> getOptionDateFilter() async {
    final res = await commonRepo.getOptionDateFilter();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => optionDateFilter.value = r,
    );
  }

  void dateFilterSwitcher(int id) async {
    if (id == 4) {
      await showFilterDatePicker();
    }
    dateFilterSelected.value = id;
    getOptionDateFilter();
    refreshHistoryList();
    Get.back();
  }

  Future<void> showFilterDatePicker() async {
    final locale = Get.find<LanguageService>();

    final picker = await showDateRangePicker(
      context: Get.context!,
      locale: Locale(locale.currLang.value, ''),
      firstDate: Jiffy().subtract(years: 1).dateTime,
      lastDate: Jiffy().dateTime,
      saveText: 'Save',
      builder: (ctx, child) {
        return Theme(
          data: Get.theme.copyWith(
            appBarTheme: Get.theme.appBarTheme.copyWith(
              color: GicColors.orange1,
            ),
            colorScheme: Get.theme.colorScheme.copyWith(
              primary: GicColors.blue1,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picker != null) {
      startDateFilter.value = picker.start;
      endDateFilter.value = picker.end;
      final formattedStartDate = startDateFilter.value.toDefaultFormat();
      final formattedEndDate = endDateFilter.value.toDefaultFormat();
    }
  }

  Future<void> getActivityProfile() async {
    activityShimmer.value = true;
    final res = await gicTradeRepo.getActivityProfile(
      type: typeIdAccount.value,
      dateFilter: dateFilterSelected.value,
      startDate: dateFilterSelected.value == 4
          ? Jiffy(startDateFilter.value).format('y-MM-dd')
          : "",
      endDate: dateFilterSelected.value == 4
          ? Jiffy(endDateFilter.value).format('y-MM-dd')
          : "",
    );
    res.fold(
      (l) => errorSnackbar(l),
      (r) => activityItem.value = r,
    );
    activityShimmer.value = false;
  }

  Future<void> deleteAccount() async {
    final formValid = formKey.currentState?.validate() ?? false;
    if (!formValid) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }
    final res = await gicTradeRepo.deleteAccount(
      accountNumber: int.parse(loginNumber.value),
      serverId: serverId.value,
      reason: reasonCtrl.text,
    );
    res.fold((l) => errorSnackbar(l), (r) {
      reasonCtrl.clear();
      getAccountsVoid();
      Get.until(ModalRoute.withName(GicTradeRoutes.main));
      successSnackbar('signal.deletePendingAlert'.tr);
    });
  }
}
