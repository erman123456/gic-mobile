import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/form_master_controller.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';

class TraderAccountSelect extends GetView<FormMasterController> {
  const TraderAccountSelect({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'label.selectAccount'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Obx(
      () => ListView.separated(
        itemCount: controller.traderAccountSelectionList.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (_, i) {
          final currItem = controller.traderAccountSelectionList[i];
          final isSelected = controller.traderAccountSelection.value == currItem
            ..toString();
          return ListTile(
            leading: DefaultImageNetwork(
              imageUrl: currItem.image,
              width: 48,
              height: 48,
            ),
            title: Text(
              "${currItem.accountType} - ${currItem.accountNumber}",
              style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
            ),
            subtitle: Text(
              'Equity: ${currItem.equity.toPriceFormat()} GICT',
            ),
            trailing: Visibility(
              visible: isSelected,
              child: SvgPicture.asset(
                Assets.check,
                colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
              ),
            ),
            onTap: () {
              controller.traderAccountSelection.value = currItem;
              Get.back();
            },
          );
        },
      ),
    );
  }
}
