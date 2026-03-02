import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/gic_trade_request_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';

class RequestTypeChildView extends GetView<GicTradeRequestController> {
  const RequestTypeChildView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'gicTrade.selectAccountType'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Obx(
      () {
        if (controller.childAccTypes.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView.separated(
          itemCount: controller.childAccTypes.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, index) {
            final currItem = controller.childAccTypes[index];

            return ListTile(
              title: Text(currItem.name, style: GicTextStyle.h6),
              subtitle: Text(currItem.description, style: GicTextStyle.label),
              leading: DefaultImageNetwork(
                imageUrl: currItem.imagePath,
                width: 64,
                height: 64,
              ),
              trailing: Obx(
                () => currItem.id == controller.currChildAccType.value
                    ? SvgPicture.asset(
                        Assets.check,
                  colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
                        width: 24,
                      )
                    : const SizedBox(width: 24),
              ),
              onTap: () {
                controller.currChildAccType.value = currItem.id;
                controller.onSelectChildAccountType();
              },
            );
          },
        );
      },
    );
  }
}
