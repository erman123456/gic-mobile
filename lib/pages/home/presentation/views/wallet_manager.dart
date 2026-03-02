import 'package:flutter/material.dart' hide VerticalDivider;
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/vertical_divider.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/affiliate_routes.dart';
import 'package:gic_mobile/shared/api/api_status.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

class WalletManager extends GetView<HomeController> {
  const WalletManager({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // _buildActionButton(),
        // const VerticalDivider(height: 24).padding(horizontal: 4),
        const SizedBox(width: 12),
        Expanded(
          child: Obx(
            () => _actionSection(
              apiStatus: controller.getBalanceStatus.value,
              title: "${controller.assetsApproximate.value} GICT",
              subtitle: 'home.doDeposit'.tr,
              onTap: () => controller.goToNamedOrLogin(Routes.deposit),
            ),
          ),
        ),
        const VerticalDivider(height: 24).padding(horizontal: 4),
        Expanded(
          child: Obx(
            () => _actionSection(
              apiStatus: controller.getBalanceStatus.value,
              title: "${controller.traderAffiliateLastWeek.value} GICT",
              subtitle: 'Last Week Bonus',
              onTap: () => controller.goToNamedOrLogin(AffiliateRoutes.main),
            ),
          ),
        ),
      ],
    ).decorated(
      color: GicColors.white,
      borderRadius: BorderRadius.circular(Dimens.borderRadius),
      border: Border.all(color: GicColors.black5),
    );
  }

  Widget _actionSection({
    required ApiStatus apiStatus,
    required String title,
    required String subtitle,
    required VoidCallback? onTap,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        apiStatus == ApiStatus.loading
            ? const DefaultShimmer(height: 12)
            : Text(
                title,
                style: GicTextStyle.caption1,
              ),
        Text(
          subtitle,
          style: GicTextStyle.label.copyWith(color: GicColors.orange1),
        ),
      ],
    ).padding(all: 8).ripple().gestures(onTap: onTap);
  }
}
