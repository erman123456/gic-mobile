import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/detail_buy_market_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/payment_controller.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/guide_info_widget.dart';
import 'package:gic_mobile/shared/widget/tnc_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class PaymentView extends GetView<PaymentController> {
  const PaymentView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'btnExchange'.tr),
      body: buildBody(),
      bottomNavigationBar: _bottomNavigationBar(),
    );
  }

  Widget buildBody() {
    return Obx(() {
      final detailData = controller.detailBuyNft.value;

      if (detailData == null) {
        return const Center(child: CircularProgressIndicator());
      }
      return [
        _profile().center().padding(bottom: 6),
        _totalCard('label.yourBalance'.tr,
            '${detailData.balance.toPriceFormat()}  ${detailData.iso}'),
        _totalCard(detailData.name,
            '${detailData.price.toPriceFormat()}  ${detailData.iso}'),
        const SizedBox(height: 10),
        _infoVisibility(detailData),
        const SizedBox(height: 10),
        _guideInfo(),
      ].toColumn(crossAxisAlignment: CrossAxisAlignment.start).padding(all: 14);
    });
  }

  Widget _profile() {
    return [
      DefaultImageNetwork(
        imageUrl: UserInfoUtils().image ?? '',
        width: 30,
        height: 30,
      ).clipOval(),
      [
        Text(UserInfoUtils().fullName ?? 'username',
            style: GicTextStyle.caption1),
        Text(
          'GIC Verse',
          style: GicTextStyle.caption2.copyWith(
            color: GicColors.black2,
          ),
        ),
      ]
          .toColumn(crossAxisAlignment: CrossAxisAlignment.start)
          .padding(left: 12),
    ].toRow(mainAxisAlignment: MainAxisAlignment.center);
  }

  Widget _totalCard(name, value) {
    return [
      Text(name, style: GicTextStyle.body2),
      Text(
        value,
        style: GicTextStyle.h6.copyWith(color: GicColors.orange1),
      ),
    ]
        .toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
        .padding(all: 16)
        .card(color: GicColors.black4.withOpacity(0.2), elevation: 0);
  }

  Widget _bottomNavigationBar() {
    return [
      TncWidget(
        labels: [
          'requestTradingAccount.section1'.tr,
          ' ${'gicTrade.agreeTerms2'.tr} ',
          'gicTrade.agreeTerms3'.tr,
        ],
        onTaps: [null, () => controller.onTapTermShow(), null],
      ).padding(horizontal: 16),
      const SizedBox(height: 12),
      OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: GicColors.orange1),
          padding: const EdgeInsets.symmetric(vertical: 8),
          textStyle: GicTextStyle.h5,
        ),
        onPressed: () => controller.onTapTopUpSaldo(),
        child: Text('label.depositBalance'.tr),
      ).width(double.infinity).padding(horizontal: 21),
      Obx(
        () => DefaultSubmitButton(
          label: 'btnExchange'.tr,
          onTap: () => controller.onTapBuyMarketNft(controller.mmId.value),
          isLoading: controller.isLoadingPay.isTrue,
        ),
      ),
    ].toColumn(mainAxisSize: MainAxisSize.min);
  }

  Widget _infoVisibility(DetailBuyMarketNftEntity detailData) {
    return Visibility(
      visible: detailData.total < 0,
      child: RichText(
        text: TextSpan(
          text: 'NB : ',
          style: GicTextStyle.label,
          children: [
            TextSpan(
              text: 'label.yourBalanceInsufficientWithIso'
                  .trParams({"iso": detailData.iso}),
              style: GicTextStyle.labelButton.copyWith(color: GicColors.red),
            ),
          ],
        ),
      ),
    );
  }

  Widget _guideInfo() {
    return GuideInfoWidget(
      guideInfo: controller.buyNftInfo.value,
    );
  }
}
