import 'package:flutter/material.dart' hide VerticalDivider;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_detail_controller.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:jiffy/jiffy.dart';
import 'package:styled_widget/styled_widget.dart';

class MasterDetailDescription extends GetView<ProviderDetailController> {
  const MasterDetailDescription({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _username(),
        const SizedBox(height: 12),
        Obx(() {
          final detailData = controller.detailData.value;
          if (detailData == null) {
            return const DefaultShimmer(height: 32);
          }

          return Text(
            detailData.description,
            style: GicTextStyle.caption1,
          ).alignment(Alignment.centerLeft);
        }),
      ],
    ).padding(horizontal: 14);
  }

  Widget _username() {
    return Obx(
      () {
        final detailData = controller.detailData.value;
        final date = Jiffy(detailData?.registeredAt.toString()).yMMMd;
        if (detailData == null) {
          return const DefaultShimmer(height: 12);
        }

        return [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(detailData.name, style: GicTextStyle.h6),
              Visibility(
                // visible: detailData.status.id == 2,
                visible: false,
                child: SvgPicture.asset(Assets.blueCheck),
              ),
              // const VerticalDivider().padding(horizontal: 8),
              const SizedBox(width: 4, height: 4)
                  .backgroundColor(GicColors.black)
                  .clipOval()
                  .padding(horizontal: 6),
              Text(
                detailData.signalProviderType.name,
                style: GicTextStyle.h6.copyWith(color: GicColors.orange1),
              ),
            ],
          ),
          _item(
            item: 'socialTrade.followingList.subFee'.tr,
            value: '${detailData.subscriberCharge} GICT',
          ),
          _item(
            item: 'socialTrade.joinAt'.tr,
            value: date,
          ),
        ].toColumn();
      },
    );
  }

  Widget _item({String? item, String? value}) {
    return Row(
      children: [
        Text(
          '$item',
          style: GicTextStyle.caption2.copyWith(color: GicColors.black2),
        ).padding(right: 4),
        Text(
          '$value',
          style: GicTextStyle.caption2.copyWith(color: GicColors.black1),
        ),
      ],
    );
  }
}
