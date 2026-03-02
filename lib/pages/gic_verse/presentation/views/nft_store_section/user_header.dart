import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/nft_store_controller.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/crypto_transfer_routes.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

class UserHeader extends GetView<NftStoreController> {
  const UserHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutGrid(
      columnSizes: [58.px, 1.fr, 78.px],
      rowSizes: [24.px, 32.px],
      children: [
        GridPlacement(
          rowSpan: 2,
          child: Obx(
            () => DefaultImageNetwork(
              imageUrl: controller.userImageUrl.value,
              fit: BoxFit.cover,
              width: 48,
              height: 48,
            ),
          ).clipOval().alignment(Alignment.centerLeft),
        ),
        Obx(() {
          if (controller.userName.value == null) {
            return DefaultShimmer(width: .3.sw, height: 58);
          }
          return Text(
            controller.userName.value!,
            style: GicTextStyle.body2,
            overflow: TextOverflow.ellipsis,
          );
        }),
        Visibility(
          visible: Platform.isAndroid,
          child: _buttonDeposit(
            label: 'Bridge'.tr,
            asset: Assets.exchangeWhiteArrow,
            onTap: () => UserInfoUtils().nextUserJourney(
              journeyCompleteCallback: () => Get.toNamed(Routes.bridge),
            ),
          ).center(),
        ),
        Obx(() {
          if (controller.gictBalance.value == null) {
            return DefaultShimmer(width: .3.sw, height: 58);
          }
          return Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const DefaultImageAsset(
                asset: Assets.wgictCoinImage,
                width: 16,
                height: 16,
              ),
              const SizedBox(width: 8),
              Text(
                "${controller.gictBalance.value!.toPriceFormat()}  GICT",
                style: GicTextStyle.body2.copyWith(color: GicColors.orange1),
              ),
            ],
          );
        }).alignment(Alignment.centerLeft),
        Visibility(
          visible: Platform.isAndroid,
          child: _buttonDeposit(
            label: 'Topup'.tr,
            asset: Assets.depositWhiteArrow,
            onTap: () => UserInfoUtils().nextUserJourney(
              journeyCompleteCallback: () => CryptoTransferRoutes.goToDeposit(iso: 'GICT'),
            ),
          ).center(),
        ),
      ],
    ).padding(horizontal: 24, bottom: 16, top: 8).decorated(
      color: Colors.white,
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(36)),
      boxShadow: [
        const BoxShadow(
          color: Colors.grey,
          offset: Offset(0.0, 2.0),
          blurRadius: 8.0,
        ),
      ],
    );
  }

  Widget _buttonDeposit({
    required String label,
    required String asset,
    required VoidCallback? onTap,
  }) {
    return Row(
      children: [
        SvgPicture.asset(asset, width: 16),
        Text(
          label,
          style: GicTextStyle.caption2.copyWith(color: Colors.white),
          textAlign: TextAlign.center,
        ).expanded(),
      ],
    )
        .padding(left: 6, vertical: 4) //
        .ripple()
        .decorated(
            color: GicColors.orange1, borderRadius: BorderRadius.circular(4))
        .gestures(onTap: onTap);
  }
}
