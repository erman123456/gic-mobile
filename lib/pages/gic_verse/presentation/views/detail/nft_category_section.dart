import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/detail_gic_verse_controller.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/nft_store_section/nft_item.dart';
import 'package:styled_widget/styled_widget.dart';

class NftCategorySection extends GetView<DetailGicVerseController> {
  const NftCategorySection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return buildBody();
  }

  Widget buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'gicVerse.anotherNFTCategory'.tr,
          style: GicTextStyle.body4.copyWith(color: GicColors.orange1),
        ),
        const SizedBox(height: 8),
        _anotherNfts().height(320),
        const SizedBox(height: 36),
      ],
    );
  }

  Widget _anotherNfts() {
    return Obx(() {
      if (controller.marketAnotherNft.isEmpty) {
        return const CircularProgressIndicator();
      }

      return ListView.builder(
        physics: const ClampingScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: controller.marketAnotherNft.length,
        itemBuilder: (context, index) {
          final currItem = controller.marketAnotherNft[index];
          return NftItem(
            showBuyButton:
                controller.marketStatus.value?.isShowExchange ?? true,
            currItem: currItem,
            onTapBuy: currItem.stock <= 0
                ? null
                : () => controller.getDetailCategory('${currItem.mmId}'),
            onTapCard: () => controller.getDetailCategory('${currItem.mmId}'),
          ).padding(horizontal: 4).alignment(Alignment.topCenter);
        },
      );
    });
  }
}
