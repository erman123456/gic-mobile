import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/nft_store_entity.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class NftItem extends StatelessWidget {
  static const borderOutlineColor = Color(0xffEBEBF0);

  final NftStoreEntity currItem;
  final VoidCallback? onTapCard;
  final VoidCallback? onTapBuy;
  final bool showBuyButton;

  const NftItem({
    Key? key,
    required this.currItem,
    this.onTapCard,
    this.onTapBuy,
    this.showBuyButton = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        DefaultImageNetwork(
          imageUrl: currItem.image,
          fit: BoxFit.contain,
          width: .5.sw - ((4 * 16)),
          height: .5.sw - ((4 * 16)),
        ).clipRRect(all: 8),
        const SizedBox(height: 8),
        Text(
          currItem.name,
          style: GicTextStyle.caption1,
        ),
        const SizedBox(height: 6),
        Text(
          'Equity: ${currItem.equity.toPriceWithIso()}',
          style: GicTextStyle.label,
        ),
        const SizedBox(height: 6),
        Text(
          currItem.status,
          style: GicTextStyle.label.copyWith(
            color: currItem.stock == 0 ? GicColors.red : GicColors.black2,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '${currItem.stock}/${currItem.max}',
          style: GicTextStyle.label.copyWith(
            color: currItem.stock == 0 ? GicColors.red : GicColors.black2,
          ),
        ),
        const SizedBox(height: 6),
        [
          DefaultImageNetwork(
            imageUrl: currItem.price.image,
            width: 12,
            height: 12,
          ),
          const SizedBox(width: 8),
          Text(
            currItem.price.toPriceWithIso(),
            style: GicTextStyle.body3.copyWith(color: GicColors.orange1),
          ),
        ].toRow(mainAxisSize: MainAxisSize.min),
        const SizedBox(height: 12),
        Visibility(
          visible: showBuyButton,
          child: Text(
            'btnExchange'.tr.toUpperCase(),
            style: GicTextStyle.button2.copyWith(color: GicColors.white),
          )
              .padding(horizontal: 16, vertical: 4)
              .ripple(enable: onTapBuy != null)
              .gestures(onTap: onTapBuy)
              .clipRRect(all: 4)
              .decorated(
                color: onTapBuy != null ? GicColors.orange1 : GicColors.black3,
                borderRadius: BorderRadius.circular(4),
              ),
        ),
      ],
    )
        .padding(vertical: 16, horizontal: 8)
        .ripple(enable: onTapCard != null)
        .gestures(onTap: onTapCard)
        .clipRRect(all: 8)
        .decorated(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: borderOutlineColor, width: 1),
        )
        .width(.45.sw);
  }
}
