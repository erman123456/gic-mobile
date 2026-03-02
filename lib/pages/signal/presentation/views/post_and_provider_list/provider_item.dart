import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

enum StatusSignalProviderType {
  free,
  premium,
}

class ProviderItem extends StatelessWidget {
  final int id;
  final String imgUrl;
  final String username;
  final String signal;
  final num subscriberFee;
  final int subscriber;
  final String accurate;
  final bool isVerified;
  final ItemEntity signalProviderType;
  final StatusSignalProviderType statusSignalProviderType;
  final VoidCallback? onTap;

  const ProviderItem({
    Key? key,
    required this.id,
    required this.imgUrl,
    required this.username,
    required this.signal,
    required this.subscriberFee,
    required this.subscriber,
    required this.accurate,
    required this.isVerified,
    required this.signalProviderType,
    required this.statusSignalProviderType,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: [
        Styled.widget(
          child: Stack(
            children: [
              DefaultImageNetwork(
                imageUrl: imgUrl,
                width: 32,
                height: 32,
                fit: BoxFit.cover,
              ).clipRRect(all: 8).padding(all: 4),
              Visibility(
                visible: statusSignalProviderType ==
                    StatusSignalProviderType.premium,
                child: const DefaultImageAsset(
                  asset: Assets.premiumIconImg,
                  width: 14,
                  height: 14,
                ).positioned(top: 0, left: 0),
              ),
            ],
          ),
        ).alignment(Alignment.centerLeft),
        [
          Row(
            children: [
              Text(
                username,
                style:
                    GicTextStyle.caption1.copyWith(fontWeight: FontWeight.w500),
              ).expanded(),
              const SizedBox(width: 4),
              Visibility(
                visible: isVerified,
                child:
                    SvgPicture.asset(Assets.blueCheck, width: 12, height: 12),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              itemWithLabel('Signal'.tr, signal.toString()),
              itemWithLabel('label.subscriber'.tr, subscriber.toString()),
              Visibility(
                visible: false,
                child: itemWithLabel(
                  'label.accurate'.tr,
                  accurate,
                  valueColor: GicColors.green,
                ),
              ),
            ],
          ),
        ]
            .toColumn(crossAxisAlignment: CrossAxisAlignment.start)
            .padding(left: 10)
            .expanded(),
        const VerticalDivider(
          color: GicColors.black4,
          thickness: 2,
        ).padding(horizontal: 4).height(20),
        _subscriberFee(
          label: 'socialTrade.followingList.subFee'.tr,
          value: '$subscriberFee GICT',
          isFree: statusSignalProviderType == StatusSignalProviderType.free,
        ),
      ]
          .toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
          .padding(vertical: 8, horizontal: Dimens.horizontalPadding)
          .ripple()
          .gestures(onTap: onTap),
    );
  }

  Widget itemWithLabel(
    String label,
    String value, {
    valueColor = GicColors.black1,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          label,
          style: GicTextStyle.label.copyWith(color: GicColors.black3),
        ),
        const SizedBox(width: 4),
        Text(
          value,
          style: GicTextStyle.label.copyWith(color: valueColor),
        ),
      ],
    );
  }

  Widget _subscriberFee({
    required String label,
    required String value,
    required bool isFree,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          isFree ? 'FREE' : value,
          style: GicTextStyle.label.copyWith(
            color: isFree ? GicColors.green : GicColors.black,
          ),
        ),
        Text(
          label,
          style: GicTextStyle.label.copyWith(color: GicColors.black3),
        ),
      ],
    );
  }
}
