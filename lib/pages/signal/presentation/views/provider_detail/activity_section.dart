import 'package:flutter/material.dart' hide VerticalDivider;
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_detail_controller.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

import 'activity_item.dart';

class ActivitySection extends GetView<ProviderDetailController> {
  const ActivitySection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final refreshHelper = controller.signalPostHelper;
    return SmartRefresher(
      key: refreshHelper.globalKey,
      controller: refreshHelper.refreshCtrl,
      enablePullDown: true,
      enablePullUp: true,
      onLoading: () => refreshHelper.loadMore(),
      onRefresh: () => refreshHelper.refresh(),
      child: Obx(() {
        if (refreshHelper.itemList.isEmpty && refreshHelper.isNotProcessing) {
          return _emptyHistory();
        }

        if (refreshHelper.isFirstLoad.isTrue) {
          return const SizedBox();
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(() {
              final isOwner =
                  controller.detailData.value?.isProviderOwner ?? false;
              final isSubscribed =
                  controller.detailData.value?.isSubscribed ?? false;
              final isFree =
                  controller.detailData.value?.signalProviderType.id == 1;
              return Visibility(
                visible: !(isOwner || isSubscribed || isFree),
                child: Text(
                  'signal.oldPostNotice'.tr,
                  style: GicTextStyle.label.copyWith(color: GicColors.black2),
                  textAlign: TextAlign.center,
                ).padding(vertical: 24, horizontal: 32),
              );
            }),
            const Divider(height: 2),
            ListView.separated(
              physics: const ClampingScrollPhysics(),
              shrinkWrap: true,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemCount: refreshHelper.itemList.length,
              itemBuilder: (_, i) {
                final currItem = refreshHelper.itemList[i];
                return ActivityItem(currItem)
                    .padding(vertical: 4)
                    .ripple()
                    .gestures(
                      onTap: () => SignalRoutes.goToPostDetail(
                        currItem.id.toString(),
                      ),
                    );
              },
            ),
          ],
        );
      }),
    );
  }

  Widget _emptyHistory() {
    final isOwner = controller.detailData.value?.isProviderOwner ?? false;
    return Center(
      child: PageBlankView(
        title: 'signal.noSignalPost'.tr,
        subTitle: isOwner ? 'signal.noSignalPost.owner'.tr : '',
        imageSvg: Assets.panaIllustNoData,
        width: 200,
        height: 200,
      ),
    ).marginOnly(bottom: 16);
  }
}
