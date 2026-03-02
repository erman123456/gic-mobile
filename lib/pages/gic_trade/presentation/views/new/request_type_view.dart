import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/gic_trade_request_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';

class RequestTypeView extends GetView<GicTradeRequestController> {
  const RequestTypeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'gicTrade.addAccount'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Obx(
      () {
        if (controller.accTypes.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView.separated(
          itemCount: controller.accTypes.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, index) {
            final currItem = controller.accTypes[index];

            return ListTile(
              title: Text(currItem.name, style: GicTextStyle.h6),
              subtitle: Text(currItem.description, style: GicTextStyle.label),
              leading: DefaultImageNetwork(
                imageUrl: currItem.imagePath,
                width: 64,
                height: 64,
              ),
              trailing: Obx(
                () => currItem.id == controller.currAccType.value
                    ? SvgPicture.asset(
                        Assets.check,
                        colorFilter: const ColorFilter.mode(
                            GicColors.orange1, BlendMode.srcIn),
                        width: 24,
                      )
                    : const SizedBox(width: 24),
              ),
              onTap: () {
                controller.currAccType.value = currItem.id;
                controller.currAccKey.value = currItem.key;
                controller.onSelectAccountType();
              },
            );
          },
        );
      },
    );
  }
}
