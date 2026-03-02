import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_trade/data/gic_trade_repository.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/ecn_feature_entity.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/crypto_transfer_routes.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/shared/widget/bottom_sheet_indicator.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class RequestEcnController extends GetxController {
  late int idParentType;
  late int idChildType;

  final ecnFeature = Rxn<EcnFeatureEntity>();
  final depositInfo = Rxn<String>();

  final IGicTradeRepository repo;

  RequestEcnController(this.repo);

  @override
  void onInit() {
    idParentType = GicTradeRoutes.getIdParentType();
    idChildType = GicTradeRoutes.getIdChildType();

    if (idParentType == -1) {
      Get.back();
      return;
    }

    loadEcnFeature();
    getDepositInfo();

    super.onInit();
  }

  Future<void> loadEcnFeature() async {
    ecnFeature.value = null;
    final res = await repo.getEcnFeature(
      idParentType: idParentType,
      idChildType: idChildType,
    );

    res.fold(
      (l) => errorSnackbar(l),
      (r) => ecnFeature.value = r,
    );
  }

  Future<void> getDepositInfo() async {
    final res = await repo.getEcnDepositInfo();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => depositInfo.value = r.description,
    );
  }

  Future<void> onTapDeposit() async {
    await Get.bottomSheet(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const BottomSheetIndicator(),
          DefaultHtmlWidget(htmlData: depositInfo.value ?? '')
              .padding(horizontal: 16),
          DefaultMenuItem(
            titleText: 'Deposit',
            leadingWidget: SvgPicture.asset(
              Assets.deposit,
              width: 21.r,
              height: 21.r,
            ),
            onTap: () => CryptoTransferRoutes.goToDeposit(iso: 'GICT'),
          ),
          DefaultMenuItem(
            titleText: 'Exchange',
            leadingWidget: SvgPicture.asset(
              Assets.exchange,
              width: 21.r,
              height: 21.r,
            ),
            onTap: () => Get.toNamed(Routes.exchange),
          ),
          DefaultMenuItem(
            titleText: 'Fund Transfer',
            leadingWidget: SvgPicture.asset(
              Assets.transfer,
              width: 21.r,
              height: 21.r,
            ),
            onTap: () => Get.toNamed(Routes.fundTransfer),
          ),
        ],
      ).safeArea(top: false),
      ignoreSafeArea: false,
      backgroundColor: GicColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
      ),
    );

    loadEcnFeature();
  }
}
