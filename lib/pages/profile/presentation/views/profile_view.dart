import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_controller.dart';
import 'package:gic_mobile/pages/profile/presentation/views/body_profile.dart';
import 'package:gic_mobile/pages/profile/presentation/views/header_profile.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/profile_routes.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody().safeArea(),
    );
  }

  Widget _buildBody() {
    return SmartRefresher(
      controller: controller.accountRefreshCtrl,
      onRefresh: () async => await controller.getDataUserInfo(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Obx(
            () => HeaderProfile(
              email: controller.email.value,
              iconPath: controller.image.value,
              memberStatus: controller.memberStatus.value,
              memberStatusId: controller.memberStatusId.value,
              onTap: () => ProfileRoutes.goToProfilePersonal(),
            ),
          ),
          Divider(height: 2.h),
          BodyProfile(
            title: 'profile.voucherP2p'.tr,
            iconPath: Assets.lIconlyArrowRightSquare,
            onTap: () => UserInfoUtils().nextUserJourney(
              journeyCompleteCallback: () => Get.toNamed(Routes.voucherP2p),
            ),
          ),
          Divider(height: 2.h),
          BodyProfile(
            title: 'profile.wdAddress'.tr,
            iconPath: Assets.lIconlyUpload,
            onTap: () => ProfileRoutes.goToManageAddress(),
          ),
          Divider(height: 2.h),
          BodyProfile(
            title: 'profile.setting'.tr,
            iconPath: Assets.lIconlySetting,
            onTap: () => ProfileRoutes.goToProfileSetting(),
          ),
          BodyProfile(
            title: 'profile.security'.tr,
            iconPath: Assets.lIconlyPassword,
            onTap: () => ProfileRoutes.goToProfileSecurity(),
          ),
          Divider(height: 2.h),
          BodyProfile(
            title: 'profile.support'.tr,
            iconPath: Assets.lIconlyMoreCircle,
            onTap: () => ProfileRoutes.goToProfileSupport(),
          ),
          Divider(height: 2.h),
          BodyProfile(
            title: 'Live Chat'.tr,
            iconPath: Assets.lIconlyChat,
            onTap: () {
              AnalyticsHandler.logEvent(name: 'trc_help_chat');
              Utils.openUrl(controller.whatsappLink.value);
            },
          ),
          BodyProfile(
            title: 'profile.community'.tr,
            iconPath: Assets.lIconlyChat,
            onTap: () => ProfileRoutes.goToProfileCommunity(),
          ),
          Obx(
            () => BodyProfile(
              title: 'profile.rate'.tr,
              iconPath: Assets.lIconlyStar,
              onTap: () => controller.onTapRate(),
              leadingText: controller.appVersion.value,
            ),
          ),
          Divider(height: 2.h),
          BodyProfile(
            title: 'profile.logOut'.tr,
            iconPath: Assets.lIconlyLogout,
            onTap: () => controller.onTapLogOut(),
          ),
        ],
      ),
    );
  }
}
