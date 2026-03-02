import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_detail_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_and_provider_list/provider_item.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class SignalProviderList extends GetView<HomeController> {
  const SignalProviderList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final listProvider = controller.listSignalProvider;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'signal.latestSignal'.tr,
              style: GicTextStyle.h5.copyWith(color: GicColors.black),
              textAlign: TextAlign.start,
            ),
            const Spacer(),
            TextButton(
              onPressed: () => Get.toNamed(SignalRoutes.main),
              child: Text('btnSeeMore'.tr),
            ),
          ],
        ).padding(left: 14, right: 14),
        Obx(
          () {
            const borderColor = GicColors.black5;

            return ListView.builder(
              itemCount: listProvider.length,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (_, index) {
                final currItem = listProvider[index];
                final isLastItem = index == listProvider.length - 1;

                return newItemList(currItem).border(
                  bottom: isLastItem ? 0 : .5,
                  color: isLastItem ? Colors.transparent : borderColor,
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget newItemList(ProviderDetailEntity item) {
    return ProviderItem(
      id: item.id.toInt(),
      imgUrl: item.displayImage,
      username: item.name,
      signal: item.signal.toString(),
      subscriberFee: item.subscriberCharge,
      subscriber: item.subscriber,
      accurate: item.accuracy,
      statusSignalProviderType: item.signalProviderType.id == 1
          ? StatusSignalProviderType.free
          : StatusSignalProviderType.premium,
      signalProviderType: item.signalProviderType,
      isVerified: false,
      onTap: () {
        if (item.isProviderOwner) {
          SignalRoutes.goToProviderMasterDetail(
            item.id.toString(),
          );
        } else {
          SignalRoutes.goToProvider(item.id.toString());
        }
      },
    );
  }

  Widget itemList(ProviderDetailEntity item) {
    return LayoutGrid(
      rowSizes: [auto, 16.px],
      columnSizes: [auto, 1.fr],
      columnGap: 14,
      children: [
        GridPlacement(
          rowSpan: 2,
          child: DefaultImageNetwork(
            imageUrl: item.displayImage,
            width: 32,
            height: 32,
          ).clipRRect(all: 8),
        ),
        Row(
          children: [
            Text(item.name),
            Visibility(
              visible: item.status.id == 2,
              child: SvgPicture.asset(Assets.blueCheck).padding(horizontal: 4),
            ),
            const VerticalDivider(thickness: 2),
            Text(item.signalProviderType.name),
          ],
        ),
        Row(
          children: [
            itemWithLabel("Signal", item.signal.toString()),
            Visibility(
              // premium
              visible: item.signalProviderType.id == 2,
              child: itemWithLabel(
                'signal.subscribeFee'.tr,
                item.subscriberCharge.toString(),
              ).padding(left: 12),
            ),
          ],
        )
      ],
    );
  }

  Widget itemWithLabel(String label, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: GicTextStyle.label.copyWith(color: GicColors.black3),
        ),
        const SizedBox(width: 4),
        Text(
          value,
          style: GicTextStyle.label.copyWith(color: GicColors.black),
        ),
      ],
    );
  }
}
