import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_personal_controller.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ProfilePersonalView extends GetView<ProfilePersonalController> {
  const ProfilePersonalView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'profile.personalAppbar'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return RefreshIndicator(
      onRefresh: () async => await controller.updateUserInfo(),
      child: ListView(
        children: <Widget>[
          DefaultMenuItem(
            showArrow: false,
            titleText: 'label.email'.tr,
            trailingWidget: Obx(
              () => _verifiedStatus(
                isVerified: controller.isEmailVerified.value,
                unverifiedLabel: 'reg.verifyEmail'.tr,
                verifiedLabel: UserInfoUtils().email ?? '',
              ),
            ),
            onTap: () => controller.onTapEmailVerification(),
          ),
          DefaultMenuItem(
            showArrow: false,
            titleText: 'label.phone'.tr,
            trailingWidget: Obx(
              () => _verifiedStatus(
                isVerified: controller.isOtpVerified.value,
                unverifiedLabel: 'reg.otp.section1'.tr,
                verifiedLabel: UserInfoUtils().phone ?? '',
              ),
            ),
            onTap: () => controller.isEmailVerified.value
                ? controller.onTapVerificationOtp()
                : errorSnackbar('profile.emailNotVerified'.tr),
          ),
          DefaultMenuItem(
            showArrow: false,
            titleText: 'label.kycVerify'.tr,
            trailingWidget: Obx(() {
              return _formVerifiedStatus(
                idStatus: controller.kycStatus.value,
                statusName: UserInfoUtils().kycStatusName ?? '',
                canSubmit: controller.isOtpVerified.value,
              );
            }),
            onTap: () => controller.onTapIdentityVerify(),
          ),
          // --------- LEGAL FORM ---------
          // DefaultMenuItem(
          //   showArrow: false,
          //   titleText: 'label.legalFormVerify'.tr,
          //   trailingWidget: Obx(() {
          //     return _formVerifiedStatus(
          //       idStatus: controller.legalFormStatus.value,
          //       statusName:
          //           UserInfoUtils().advancedVerificationStatusName ?? '',
          //       canSubmit: UserInfoUtils().kycStatus == 1,
          //     );
          //   }),
          //   onTap: () => controller.onTapLegalForm(),
          // ),
          // --------- /LEGAL FORM ---------
        ],
      ),
    );
  }

  /// untuk form yang nilai [idStatus] bool
  Widget _verifiedStatus({
    required bool isVerified,
    required String unverifiedLabel,
    required String verifiedLabel,
  }) {
    if (controller.isLoading.value) {
      return const DefaultShimmer(width: 150, height: 20);
    }

    if (!isVerified) {
      return Text(
        unverifiedLabel,
        style: GicTextStyle.caption1.copyWith(color: GicColors.orange1),
      );
    }

    return Text(
      verifiedLabel,
      style: GicTextStyle.caption1,
    );
  }

  /// untuk form yang pakai 3 state [idStatus]
  Widget _formVerifiedStatus(
      {required int idStatus,
      required String statusName,
      bool canSubmit = false}) {
    if (controller.isLoading.value) {
      return const DefaultShimmer(width: 150, height: 20);
    }

    if (idStatus == 2) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(Assets.blueCheck),
          const SizedBox(width: 4),
          Text(statusName),
        ],
      );
    }

    Color textColor = GicColors.orange1;
    if (idStatus == 0 && !canSubmit) {
      textColor = GicColors.black3;
    }

    return Text(
      statusName,
      style: GicTextStyle.caption1.copyWith(color: textColor),
    );
  }
}
