import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/account_detail_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/nft_store_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/detail_gic_verse_controller.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

import 'nft_category_section.dart';

class DetailView extends GetView<DetailGicVerseController> {
  const DetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DefaultAppBar(title: 'Detail GIC Verse'),
      body: buildBody().padding(vertical: 8, horizontal: 16),
    );
  }

  Widget buildBody() {
    return Obx(
      () {
        final detailData = controller.detailData.value;
        final mmData = controller.mmDetail.value;

        if (detailData == null || mmData == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              _cardMarket(detailData),
              _cardProfit(mmData).padding(vertical: 18),
              _nftDescription(),
              _levelRate().height(30).padding(vertical: 10),
              _benefitMM(detailData.benefitDescription).padding(bottom: 15),
              const NftCategorySection(),
            ],
          ),
        );
      },
    );
  }

  Widget _cardMarket(NftStoreEntity detailData) {
    final canBuy = detailData.stock > 0;

    return [
      Text(
        detailData.name,
        style: GicTextStyle.h5,
      ).padding(bottom: 12),
      [
        DefaultImageNetwork(
          imageUrl: detailData.image,
          width: 140,
          height: 140,
          fit: BoxFit.contain,
        ).clipRRect(all: Dimens.borderRadius),
        [
          Text(
            detailData.name,
            style: GicTextStyle.body2,
          ).padding(bottom: 9),
          const SizedBox(height: 8),
          Text(
            detailData.status,
            style: GicTextStyle.label.copyWith(color: GicColors.black2),
          ),
          Text(
            '${detailData.stock}/${detailData.max}',
            style: GicTextStyle.label.copyWith(color: GicColors.black2),
          ).padding(vertical: 5),
          [
            DefaultImageNetwork(
              imageUrl: detailData.price.image,
              fit: BoxFit.fill,
              width: 16,
              height: 16,
            ).padding(right: 5),
            Text(
              detailData.price.toPriceWithIso(),
              style: GicTextStyle.caption1.copyWith(color: GicColors.orange1),
            ),
          ].toRow(),
          Visibility(
            visible: controller.marketStatus.value?.isShowExchange ?? true,
            child: Row(
              children: [
                const DefaultImageAsset(
                  asset: Assets.cartImg,
                  width: 16,
                  height: 16,
                  color: GicColors.white,
                ),
                Text(
                  'btnExchange'.tr,
                  style: GicTextStyle.caption1.copyWith(color: GicColors.white),
                ).padding(horizontal: 15),
              ],
            )
                .padding(vertical: 5, horizontal: 10)
                .ripple(enable: canBuy)
                .card(
                  color: canBuy ? GicColors.orange1 : GicColors.black4,
                  elevation: 0,
                )
                .gestures(
                  onTap: canBuy
                      ? () => UserInfoUtils().nextUserJourney(
                            journeyCompleteCallback: () =>
                                controller.buyNft(idMm: detailData.mmId),
                          )
                      : null,
                ),
          ),
        ]
            .toColumn(crossAxisAlignment: CrossAxisAlignment.start)
            .padding(left: 11),
      ].toRow(crossAxisAlignment: CrossAxisAlignment.start),
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start);
  }

  Widget _cardProfit(AccountDetailEntity detailData) {
    return [
      __cardItem(
        label: 'Profit / Loss (${'label.last7days'.tr})',
        value: '${detailData.profit.toPriceFormat()} GICT',
      ).expanded(),
      __cardItem(
        label: 'label.profitAllTime'.tr,
        value: '${detailData.totalProfit.toPriceFormat()} GICT',
      ).expanded(),
    ].toRow();
  }

  Widget _levelRate() {
    final items = controller.nftRarity;

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: items.length,
      shrinkWrap: true,
      itemBuilder: (BuildContext context, int index) {
        final currItem = items[index];
        return __levelItem(imagePath: currItem.image, name: currItem.name)
            .width(100);
      },
    );
  }

  Widget _nftDescription() {
    return RichText(
      text: TextSpan(
        text: 'NFT ',
        style: GicTextStyle.label.copyWith(color: GicColors.orange1),
        children: [
          TextSpan(text: 'gicVerse.aboutNft'.tr, style: GicTextStyle.label),
        ],
      ),
    );
  }

  Widget _benefitMM(String benefitDescription) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'gicVerse.mmBenefit'.tr,
          style: GicTextStyle.body4.copyWith(color: GicColors.orange1),
        ).padding(bottom: 4),
        DefaultHtmlWidget(
          htmlData: benefitDescription,
        ),
      ],
    );
  }

  Widget __cardItem({required String label, required String value}) {
    return [
      Text(
        label,
        style: GicTextStyle.medium10,
      ).padding(bottom: 2),
      Text(
        value,
        style: GicTextStyle.body2,
      ),
    ]
        .toColumn(crossAxisAlignment: CrossAxisAlignment.start)
        .padding(all: 10)
        .card(
          elevation: 0,
          shape: RoundedRectangleBorder(
              side: const BorderSide(color: GicColors.orange1),
              borderRadius: BorderRadius.circular(4)),
        );
  }

  Widget __levelItem({required String imagePath, required String name}) {
    return [
      DefaultImageNetwork(
        imageUrl: imagePath,
        width: 24,
        height: 24,
      ),
      Text(name, style: GicTextStyle.label).padding(left: 6),
    ].toRow();
  }
}
