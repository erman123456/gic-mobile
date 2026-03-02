import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_setting_sosmed_controller.dart';
import 'package:gic_mobile/pages/profile/presentation/views/settings/sosmed_link/password_confirmation_view.dart';
import 'package:gic_mobile/shared/sosmed_login_helper.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';

class SosmedLinkView extends GetView<ProfileSettingSosmedController> {
  const SosmedLinkView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'profile.sosmedAccount'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        _sosmedMenu(providerId: SosmedLoginHelper.facebook),
        _sosmedMenu(providerId: SosmedLoginHelper.google),
      ],
    );
  }

  Widget _sosmedMenu({required int providerId}) {
    String icon = Assets.facebook;
    String label = 'profile.sosmedAccount.account'
        .trParams({'provider': SosmedLoginHelper.getProviderName(providerId)});

    if (providerId == SosmedLoginHelper.facebook) {
      icon = Assets.facebook;
    } else if (providerId == SosmedLoginHelper.google) {
      icon = Assets.googleG;
    }

    return DefaultMenuItem(
      leadingWidget: SvgPicture.asset(icon, width: 24.r),
      titleText: label,
      trailingWidget: Obx(() {
        final status = controller.sosmedStatus.value;

        if (status == null || controller.isLoading.value) {
          return DefaultShimmer(width: 24.r, height: 8.h);
        }

        bool statusSosmed = false;

        if (providerId == SosmedLoginHelper.facebook) {
          statusSosmed = status.facebook.status;
        } else if (providerId == SosmedLoginHelper.google) {
          statusSosmed = status.google.status;
        }

        return TextButton(
          onPressed: controller.isLoading.value
              ? null
              : () {
                  if (statusSosmed) {
                    // need password for detach
                    Get.to(
                      () => PasswordConfirmationView(providerId: providerId),
                    );
                  } else {
                    controller.attach(providerId: providerId);
                  }
                },
          child: Text(
            statusSosmed ? 'label.detach'.tr : 'label.attach'.tr,
          ),
        );
      }),
    );
  }
}
