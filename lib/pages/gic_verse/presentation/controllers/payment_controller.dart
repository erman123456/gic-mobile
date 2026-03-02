import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/data/gic_verse_repository.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/detail_buy_market_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/payment/gacha_opened_view.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/payment/success_view.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/crypto_transfer_routes.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/bottom_sheet_indicator.dart';
import 'package:gic_mobile/shared/widget/default_button_with_icon.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class PaymentController extends GetxController {
  final mmId = ''.obs;
  final tncUrl = ''.obs;

  final detailBuyNft = Rxn<DetailBuyMarketNftEntity>();
  final buyMarketNft = Rxn<MyNftEntity>();

  final isAnimation = false.obs;
  final buyNftInfo = Rxn<String>();
  final isLoadingPay = false.obs;
  final isLoadingOpenGacha = false.obs;

  final IGicVerseRepository repo;

  PaymentController(this.repo);

  @override
  void onInit() {
    mmId.value = GicVerseRoutes.getMmId();
    if (mmId.isEmpty) {
      Get.back();
      errorSnackbar('Parameter not satisfied');
      return;
    }

    getDetailBuyNft();
    getTncLink();
    getBuyNftInfo();

    super.onInit();
  }

  Future<void> getTncLink() async {
    final res = await repo.getPublicFile();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => tncUrl.value = r.tncGicVerse,
    );
  }

  Future<void> onTapTermShow() async {
    Get.to(
      () => TncPdfView(
        title: 'Terms & Condition',
        url: tncUrl.value,
      ),
    );
  }

  Future<void> onTapTopUpSaldo() async {
    await Get.bottomSheet(
      [
        const BottomSheetIndicator(),
        const DefaultHtmlWidget(htmlData: 'GIC Verse TopUp')
            .padding(horizontal: 16),
        DefaultMenuItem(
          titleText: 'Bridge'.tr,
          leadingWidget: SvgPicture.asset(
            Assets.exchangeWhiteArrow,
            colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
            width: 21.r,
            height: 21.r,
          ),
          onTap: () => Get.toNamed(Routes.bridge),
        ),
        DefaultMenuItem(
          titleText: 'TopUp'.tr,
          leadingWidget: SvgPicture.asset(
            Assets.depositWhiteArrow,
            colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
            width: 21.r,
            height: 21.r,
          ),
          onTap: () => CryptoTransferRoutes.goToDeposit(iso: 'GICT'),
        ),
      ]
          .toColumn(
            mainAxisSize: MainAxisSize.min,
          )
          .safeArea(top: false),
      ignoreSafeArea: false,
      backgroundColor: GicColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
      ),
    );
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
    getDetailBuyNft();
  }

  Future<void> showGachaPreview() async {
    final widget = [
      DefaultImageNetwork(
        imageUrl: buyMarketNft.value?.rarity.imageGacha,
        width: 305,
        height: 315,
      ).center(),
      Expanded(
        child: Align(
          alignment: FractionalOffset.bottomCenter,
          child: DefaultButtonWithIcon(
            svgAssets: Assets.lIconlyShow,
            label: 'Show NFT'.tr,
            onTap: () => Get.back(),
          ),
        ),
      ),
    ].toStack();

    await Get.dialog(
      widget,
      barrierDismissible: true,
    );
  }

  Future<void> onTapOpenGacha() async {
    final nftId = buyMarketNft.value?.id;

    while (nftId == null) {
      await Utils.delay();
    }

    // call generate gacha
    isLoadingOpenGacha.value = true;
    final res = await repo.generateImageGacha(
      mmId: mmId.value,
      nftId: nftId,
    );
    isLoadingOpenGacha.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        isAnimation.value = true;

        Future.delayed(const Duration(seconds: 2), () {
          Get.to(() => const GachaOpenedView());
          isAnimation.value = false;
        });
      },
    );
  }

  Future<void> getDetailBuyNft() async {
    final res = await repo.getDetailBuyMarketNft(mmId: mmId.value);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => detailBuyNft.value = r,
    );
  }

  Future<void> onTapBuyMarketNft(String mmId) async {
    AnalyticsHandler.logEvent(name: 'trc_gic_verse_exchange');

    isLoadingPay.value = true;
    final res = await repo.buyMarketNft(mmId: mmId);
    isLoadingPay.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        buyMarketNft.value = r;
        Get.to(() => const SuccessView());
      },
    );
  }

  Future<void> getBuyNftInfo() async {
    final res = await repo.getBuyNftInfo();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => buyNftInfo.value = r.description,
    );
  }
}
