import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_support_controller.dart';
import 'package:gic_mobile/pages/profile/presentation/views/support/setting_html_view.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:styled_widget/styled_widget.dart';

class ProfileSupportView extends GetView<ProfileSupportController> {
  const ProfileSupportView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: DefaultAppBar(title: 'profile.support'.tr),
        body: Container(
          margin: const EdgeInsets.only(top: 5),
          child: Obx(
            () {
              if (controller.privacyPolicy.isEmpty) {
                return const CircularProgressIndicator.adaptive()
                    .constrained(width: 64, height: 64)
                    .center();
              } else {
                return Column(
                  children: <Widget>[
                    ListTile(
                      title: Text(
                        'profile.support.faq'.tr,
                        style: GicTextStyle.caption1
                            .copyWith(color: GicColors.black2),
                      ),
                      trailing: const Icon(Icons.keyboard_arrow_right),
                      onTap: () {
                        AnalyticsHandler.logEvent(name: 'trc_help_faq');
                        Get.to(
                          SettingHtmlView(
                            title: 'profile.support.faq'.tr,
                            htmlData: controller.faq.value,
                          ),
                        );
                      },
                    ),
                    // const Divider(),
                    // ListTile(
                    //   title: Text(
                    //     'profile.support.chat'.tr,
                    //     style: GicTextStyle.caption1
                    //         .copyWith(color: GicColors.black2),
                    //   ),
                    //   trailing: const Icon(Icons.keyboard_arrow_right),
                    //   onTap: () {
                    //     AnalyticsHandler.logEvent(name: 'trc_help_chat');
                    //     Utils.openUrl(controller.whatsapp.value);
                    //   },
                    // ),
                    const Divider(),
                    ListTile(
                      title: Text(
                        'profile.support.privacy'.tr,
                        style: GicTextStyle.caption1
                            .copyWith(color: GicColors.black2),
                      ),
                      trailing: const Icon(Icons.keyboard_arrow_right),
                      onTap: () {
                        AnalyticsHandler.logEvent(name: 'trc_help_privacy');
                        Get.to(
                          SettingHtmlView(
                            title: 'profile.support.privacy'.tr,
                            htmlData: controller.privacyPolicy.value,
                          ),
                        );
                      },
                    ),
                    const Divider(),
                  ],
                );
              }
            },
          ),
        ));
  }
}
