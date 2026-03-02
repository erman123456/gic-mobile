import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/crypto_recipient_address_entity.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/manage_address_controller.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/swipe_to_refresh_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class ManageAddressView extends GetView<ManageAddressController> {
  const ManageAddressView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'profile.wdAddress'.tr),
      body: _buildBody(),
      bottomNavigationBar: DefaultSubmitButton(
        label: 'manageAddress.addNewAddress'.tr,
        onTap: () => controller.addAddress(),
      ),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      if (controller.isLoadingAddress.isTrue) {
        return const CircularProgressIndicator().center();
      }

      final listAddress = controller.listAddress.toList();

      if (listAddress.isEmpty) {
        return SwipeToRefreshWidget(
          onRefresh: () => controller.getAddressList(),
          child: PageBlankView(
            title: 'gicTrade.nothing.title'.tr,
            subTitle: 'label.subTitleNoAccount'.tr,
            imageSvg: Assets.panaIllustNoData,
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
          ).center(),
        );
      }

      return RefreshIndicator(
        onRefresh: () => controller.getAddressList(),
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: listAddress.length,
          separatorBuilder: (_, __) => const Divider(
            color: GicColors.black5,
            thickness: 4,
            height: 1,
          ),
          itemBuilder: (_, i) {
            final currItem = listAddress[i];
            return listAddressItem(currItem);
          },
        ),
      );
    });
  }

  Widget listAddressItem(CryptoRecipientAddressEntity item) {
    return Column(
      children: [
        Row(
          children: [
            Text(item.label, style: GicTextStyle.body5),
            const Spacer(),
            iconButton(
              asset: Assets.lIconlyEditSquare,
              onTap: () => controller.editAddress(item.id),
            ),
            const SizedBox(width: 4),
            iconButton(
              asset: Assets.lIconlyDelete,
              iconColor: GicColors.red,
              onTap: () => controller.deleteAddress(item.id),
            ),
          ],
        ).padding(horizontal: 16),
        ListTile(
          dense: true,
          horizontalTitleGap: 16,
          minVerticalPadding: 0,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                item.currency.name,
                style: GicTextStyle.body2,
              ),
              const SizedBox(width: 4),
              Text(
                item.network.name,
                style: GicTextStyle.caption2.copyWith(color: GicColors.orange1),
              ).padding(horizontal: 4, vertical: 2).decorated(
                    color: GicColors.black5,
                    borderRadius: BorderRadius.circular(2),
                  ),
            ],
          ),
          subtitle: Text(
            item.address,
            style: GicTextStyle.body5.copyWith(color: GicColors.black3),
          ),
          leading: DefaultImageNetwork(
            imageUrl: item.currency.leading,
            width: 48,
            height: 48,
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget iconButton({
    required String asset,
    Color iconColor = Colors.black,
    VoidCallback? onTap,
  }) {
    return SvgPicture.asset(
      asset,
      width: 21,
      height: 21,
      colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
    )
        .padding(all: 4)
        .ripple()
        .gestures(onTap: onTap)
        .clipRRect(all: 4)
        .padding(all: 2);
  }
}
