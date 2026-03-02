import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/domain/entity/followed_provider_entity.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class ProviderFollowedItem extends StatelessWidget {
  final FollowedProviderEntity item;
  final VoidCallback? onTap;

  const ProviderFollowedItem({
    Key? key,
    required this.item,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final itemProvider = item.signalProvider;

    return IntrinsicHeight(
      child: [
        Styled.widget(
          child: Stack(
            children: [
              DefaultImageNetwork(
                imageUrl: itemProvider.displayImage,
                width: 52,
                height: 52,
                fit: BoxFit.cover,
              ).clipRRect(all: 8).padding(all: 4),
              Visibility(
                visible: item.signalProvider.signalProviderType.id == 2,
                child: const DefaultImageAsset(
                  asset: Assets.premiumIconImg,
                  width: 14,
                  height: 14,
                ).positioned(top: 0, left: 0),
              ),
            ],
          ),
        ).alignment(Alignment.centerLeft),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              itemProvider.name,
              style:
                  GicTextStyle.caption1.copyWith(fontWeight: FontWeight.w500),
            ),
            itemWithLabel('Signal'.tr, itemProvider.signal.toString()),
            const SizedBox(width: 12),
            itemWithLabel(
              'label.followingSince'.tr,
              item.updatedAt.toDefaultFormat(),
            ),
            itemWithLabel(
              'label.nextBilling'.tr,
              item.nextBillAt.toDefaultFormat(),
            ),
          ],
        ).padding(left: 10).expanded(),
        const SizedBox(), // ignored
        [
          const VerticalDivider(
            color: GicColors.black4,
            thickness: 2,
          ).padding(left: 16, right: 16).height(20),
          _subscriberFee(
            label: 'Total Fee'.tr,
            value: '${item.signalProviderCharge} GICT',
            isFree: itemProvider.signalProviderType.id == 1,
          ),
        ].toRow(),
      ]
          .toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
          .padding(vertical: 8, horizontal: Dimens.horizontalPadding)
          .ripple()
          .gestures(onTap: onTap),
    );
  }

  Widget _buildAccuracyText(String gain) {
    final gainColor = gain[0] == '+' ? GicColors.green : GicColors.red;

    return Text(
      gain,
      style: GicTextStyle.label.copyWith(color: gainColor),
    );
  }

  Widget itemWithLabel(String label, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: GicTextStyle.label.copyWith(color: GicColors.black3),
        ).flexible(),
        const SizedBox(width: 4),
        Text(
          value,
          style: GicTextStyle.label.copyWith(color: GicColors.black),
        ).flexible(),
      ],
    );
  }

  Widget _subscriberFee(
      {required String label, required String value, required bool isFree}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(isFree ? 'FREE' : value,
            style: GicTextStyle.label
                .copyWith(color: isFree ? GicColors.green : GicColors.orange1)),
        const SizedBox(width: 4),
        Text(
          label,
          style: GicTextStyle.label.copyWith(color: GicColors.black3),
        ),
      ],
    );
  }
}

