import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/kyc_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:styled_widget/styled_widget.dart';

class UserStatusInfo extends StatelessWidget {
  const UserStatusInfo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userStatus = UserInfoUtils();
    final isEmailVerified = userStatus.isEmailVerified;
    final isOtpVerified = userStatus.isOtpVerified;
    final kycStatus = userStatus.kycStatus;
    final authToken = Get.find<AuthTokenService>();

    String status = '';
    String route = '';

    if (!authToken.isAuthenticated.value) {
      status = 'kyc.notLogin'.tr;
      route = Routes.login;
    } else if (!isEmailVerified) {
      status = 'kyc.emailNotVerified'.tr;
      route = Routes.emailVerification;
    } else if (!isOtpVerified) {
      status = 'kyc.notOTP'.tr;
      route = Routes.otpVerification;
    } else if (kycStatus == 1) {
      status = 'kyc.pending'.tr;
      route = KycRoutes.beingVerified;
    } else if (kycStatus == 3) {
      status = 'kyc.rejected'.tr;
      route = KycRoutes.main;
    } else if (kycStatus == 0) {
      status = 'kyc.notVerified'.tr;
      route = KycRoutes.main;
    }

    // new btn login
    if (!authToken.isAuthenticated.value) {
      return Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'kyc.notLogin'.tr,
            style: GicTextStyle.body4.copyWith(color: Colors.white),
          ),
          const SizedBox(width: 8),
          SvgPicture.asset(
            Assets.bIconlyAddUser,
            width: 14,
            height: 14,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
        ],
      )
          .padding(horizontal: 16, vertical: 8)
          .ripple()
          .decorated(
            color: GicColors.orange1,
            borderRadius: BorderRadius.circular(4),
          )
          .gestures(onTap: () => Get.toNamed(Routes.login))
          .padding(horizontal: 21, top: 12);
    }

    if (kycStatus == 3) {
      return Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            status,
            style: GicTextStyle.h7.copyWith(color: GicColors.white),
          ),
          const Icon(
            Icons.error_outline,
            color: GicColors.white,
            size: 18,
          ).padding(left: 5),
        ],
      )
          .padding(all: 8)
          .ripple()
          .card(elevation: 2, color: GicColors.red)
          .padding(all: 16, bottom: 0)
          .gestures(onTap: () => Get.toNamed(route));
    }

    if (kycStatus == 2) {
      return const SizedBox();
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          status,
          style: GicTextStyle.h7.copyWith(color: GicColors.orange1),
        ),
        const Icon(
          Icons.error_outline,
          color: GicColors.orange1,
          size: 18,
        ).padding(left: 5),
      ],
    )
        .padding(all: 7)
        .width(double.infinity)
        .card(elevation: 0, color: Colors.grey[100])
        .clipRRect(all: 10)
        .padding(left: 16, right: 16, top: 16)
        .gestures(onTap: () => Get.toNamed(route));
  }
}
