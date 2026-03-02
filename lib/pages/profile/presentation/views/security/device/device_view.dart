import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_device_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:jiffy/jiffy.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class DeviceView extends GetView<ProfileDeviceController> {
  const DeviceView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'label.device'.tr),
      body: buildBody().marginOnly(bottom: 16, right: 16, left: 16),
    );
  }

  Widget buildBody() {
    final refreshHelper = controller.listItemRefresh;
    return SmartRefresher(
      key: refreshHelper.globalKey,
      controller: refreshHelper.refreshCtrl,
      enablePullDown: true,
      enablePullUp: true,
      onLoading: () => refreshHelper.loadMore(),
      onRefresh: () => refreshHelper.refresh(),
      child: Obx(() {
        return ListView.builder(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: refreshHelper.itemList.length,
          itemBuilder: (context, index) {
            final currItem = refreshHelper.itemList[index];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currItem.device.toString(),
                  style: GicTextStyle.h5.copyWith(color: GicColors.black1),
                ).marginOnly(bottom: 12),
                Row(
                  children: [
                    Text(
                      'profile.device.date'.tr,
                      style: GicTextStyle.caption1
                          .copyWith(color: GicColors.black2),
                    ),
                    const Spacer(),
                    Text(
                      '${Jiffy(currItem.loginAt.toString()).yMMMd} ${Jiffy(currItem.loginAt.toString()).Hms}',
                      textAlign: TextAlign.end,
                      style: GicTextStyle.caption1
                          .copyWith(color: GicColors.black1),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      'profile.device.location'.tr,
                      style: GicTextStyle.caption1
                          .copyWith(color: GicColors.black2),
                    ),
                    const Spacer(),
                    Text(
                      currItem.location,
                      textAlign: TextAlign.end,
                      style: GicTextStyle.caption1
                          .copyWith(color: GicColors.black1),
                    ),
                  ],
                ).marginOnly(top: 5, bottom: 5),
                Row(
                  children: [
                    Text(
                      'profile.device.ipAddress'.tr,
                      style: GicTextStyle.caption1
                          .copyWith(color: GicColors.black2),
                    ),
                    const Spacer(),
                    Text(
                      currItem.ip,
                      textAlign: TextAlign.end,
                      style: GicTextStyle.caption1
                          .copyWith(color: GicColors.black1),
                    ),
                  ],
                ),
                const Divider(),
              ],
            );
          },
        );
      }).marginOnly(top: 8),
    );
  }
}
