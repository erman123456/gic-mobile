import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/master_detail_controller.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class MasterDetailHeader extends GetView<MasterDetailController> {
  const MasterDetailHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        final detailData = controller.detailData.value;
        if (detailData == null) {
          return const DefaultShimmer(height: 64).padding(horizontal: 12);
        }

        String subscribeFee = detailData.baseData.subscriberFee.toString();
        return LayoutGrid(
          columnSizes: [92.px, auto, 3.px, auto, 3.px, auto],
          rowSizes: [24.px, 21.px, 18.px],
          children: [
            GridPlacement(
              rowStart: 0,
              rowSpan: 3,
              child: DefaultImageNetwork(
                imageUrl: detailData.baseData.image,
                width: 68,
                height: 68,
                fit: BoxFit.cover,
              )
                  .clipRRect(all: Dimens.borderRadius)
                  .padding(horizontal: 8)
                  .gestures(
                    onTap: () => showImagePreview(detailData.baseData.image),
                  )
                  .alignment(Alignment.center),
            ),
            GridPlacement(
              columnStart: 1,
              rowStart: 0,
              rowSpan: 2,
              child: Row(
                children: [
                  const SizedBox(width: 10),
                  Text(
                    detailData.baseData.accountName,
                    style: GicTextStyle.caption1
                        .copyWith(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 4),
                  Visibility(
                    visible: detailData.baseData.isVerified,
                    child: SvgPicture.asset(Assets.blueCheck,
                        width: 12, height: 12),
                  ),
                ],
              ),
            ),
            GridPlacement(
              columnStart: 1,
              columnSpan: 2,
              rowStart: 1,
              child: Row(
                children: [
                  const SizedBox(width: 10),
                  Text(
                    'Server'.tr,
                    style:
                        const TextStyle(fontSize: 10, color: GicColors.black2),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    detailData.baseData.serverName,
                    style: const TextStyle(
                        fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ],
              ).alignment(Alignment.centerLeft),
            ),
            GridPlacement(
              columnStart: 1,
              columnSpan: 2,
              rowStart: 2,
              child: Row(
                children: [
                  const SizedBox(width: 10),
                  Text(
                    'socialTrade.joinAt'.tr,
                    style:
                        const TextStyle(fontSize: 10, color: GicColors.black2),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    detailData.baseData.joinDate.toDefaultFormat(),
                    style: const TextStyle(
                        fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ],
              ).alignment(Alignment.centerLeft),
            ),
          ],
        );
      },
    );
  }

  Color gainTextColor(String? value) {
    return (value ?? '').isNegative() ? GicColors.red : GicColors.green;
  }
}
