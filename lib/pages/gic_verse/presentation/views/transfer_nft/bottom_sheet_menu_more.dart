import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/gic_verse_controller.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:styled_widget/styled_widget.dart';

class BottomSheetMenuMore extends GetView<GicVerseController> {
  const BottomSheetMenuMore({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        _claimButton(
          icon: Assets.lIconlyPaperUpload,
          label: 'gicVerse.claimAllReward.title'.tr,
          onTap: () {
            Get.find<AuthTokenService>().isAuthenticated.isTrue
                ? GicVerseRoutes.goToClaimAllReward()
                : Get.toNamed(Routes.login);
          },
        ),
        _claimButton(
          icon: Assets.lIconlyActivity,
          label: 'gicVerse.myFreeNft'.tr,
          onTap: () {
            AnalyticsHandler.logEvent(name: 'trc_gic_verse_my_free_nft');

            Get.find<AuthTokenService>().isAuthenticated.isTrue
                ? GicVerseRoutes.goToMyFreeNft()
                : Get.toNamed(Routes.login);
          },
        )
      ],
    );
  }

  Widget _claimButton({
    required String icon,
    required String label,
    required VoidCallback? onTap,
  }) {
    return Row(
      children: [
        SvgPicture.asset(
          icon,
          width: 34,
          height: 34,
          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        ),
        Text(
          label,
          style: GicTextStyle.caption1.copyWith(color: Colors.white),
        ).padding(left: 12),
        const Spacer(),
        SvgPicture.asset(
          Assets.lIconlyArrowRight2,
          width: 20,
          height: 20,
          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        ),
      ],
    )
        .padding(vertical: 6, horizontal: 8)
        .ripple()
        .gestures(onTap: onTap)
        .decorated(
      color: GicColors.orange1,
      borderRadius: BorderRadius.circular(8),
    )
        .padding(horizontal: 12, vertical: 8);
  }
}
