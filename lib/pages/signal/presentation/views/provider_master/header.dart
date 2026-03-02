import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_master_detail_controller.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class ProviderDetailHeader extends GetView<ProviderMasterDetailController> {
  const ProviderDetailHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        final detailData = controller.detailData.value;
        // final date = Jiffy(detailData?.registeredAt.toString()).yMMMd;
        return IntrinsicHeight(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DefaultImageNetwork(
                imageUrl: detailData?.displayImage ?? '',
                width: 68,
                height: 68,
                fit: BoxFit.cover,
              )
                  .clipRRect(all: Dimens.borderRadius)
                  .padding(horizontal: 8)
                  .gestures(
                    onTap: () =>
                        showImagePreview(detailData?.displayImage ?? ''),
                  ),
              Column(
                children: [
                  Text(
                    '${detailData?.signal ?? '-'}',
                    style: GicTextStyle.h5.copyWith(
                      color: GicColors.black1,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        'Signal'.tr,
                        style: GicTextStyle.label
                            .copyWith(color: GicColors.black2),
                      ).padding(top: 7, bottom: 7),
                    ],
                  ),
                ],
              ),
              const VerticalDivider(
                color: GicColors.black4,
                thickness: 2,
              ).padding(left: 16, right: 16).height(20),
              Column(
                children: [
                  Text(
                    '${detailData?.subscriber ?? '-'}',
                    style: GicTextStyle.h5.copyWith(
                      color: GicColors.green,
                    ),
                  ).padding(bottom: 8),
                  Text(
                    'Subscriber'.tr,
                    textAlign: TextAlign.left,
                    style: GicTextStyle.label.copyWith(color: GicColors.black2),
                  ).padding(bottom: 8),
                ],
              ).ripple().gestures(
                    onTap: () => SignalRoutes.goToSubscriberSignal(
                      controller.idProvider,
                    ),
                  ),
              Visibility(
                visible: false,
                child: const VerticalDivider(
                  color: GicColors.black4,
                  thickness: 2,
                ).padding(left: 16, right: 16).height(20),
              ),
              Visibility(
                visible: false,
                child: Column(
                  children: [
                    Text(
                      detailData?.accuracy ?? '-',
                      style: GicTextStyle.h5.copyWith(
                        color: GicColors.green,
                      ),
                    ).padding(bottom: 8),
                    Text(
                      'signal.accuracy.label'.tr,
                      textAlign: TextAlign.left,
                      style:
                          GicTextStyle.label.copyWith(color: GicColors.black2),
                    ).padding(bottom: 8),
                  ],
                ),
              ),
            ],
          ).padding(right: 10),
        );
      },
    );
  }

  Color gainTextColor(String? value) {
    return (value ?? '').isNegative() ? GicColors.red : GicColors.green;
  }
}
