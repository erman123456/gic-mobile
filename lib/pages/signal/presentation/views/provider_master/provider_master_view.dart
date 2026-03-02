import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_detail_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_master_controller.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/status_utils.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class ProviderMasterView extends GetView<ProviderMasterController> {
  const ProviderMasterView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody().padding(vertical: 8),
      bottomNavigationBar: DefaultSubmitButton(
        label: 'gicTrade.addAccount'.tr,
        onTap: () => controller.addAccountProvider(),
      ),
    );
  }

  DefaultAppBar _buildAppBar() {
    PopupMenuEntry<int> menuItem(int value, String label) {
      return PopupMenuItem(
        value: value,
        child: Text(
          label,
          style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
        ),
      );
    }

    return DefaultAppBar(
      title: 'Signal Provider'.tr,
      actions: [
        PopupMenuButton<int>(
          offset: const Offset(0, 56),
          icon: SvgPicture.asset(
            Assets.lIconlyVectorPoint3,
            width: 15,
            height: 15,
            colorFilter:
                const ColorFilter.mode(GicColors.black1, BlendMode.srcIn),
          ),
          onSelected: (selectedIndex) {
            switch (selectedIndex) {
              case 1:
                controller.showDeleteButton.toggle();
                break;
            }
          },
          itemBuilder: (_) => [
            menuItem(1, 'label.deleteAccount'.tr),
          ],
        ),
      ],
    );
  }

  Widget _buildBody() {
    final refreshHelper = controller.myProviderRefreshCtrlHelper;

    return SmartRefresher(
      key: refreshHelper.globalKey,
      enablePullDown: true,
      enablePullUp: true,
      onLoading: () => refreshHelper.loadMore(),
      onRefresh: () => refreshHelper.refresh(),
      controller: refreshHelper.refreshCtrl,
      child: Obx(() {
        final RxList<ProviderDetailEntity> lists = refreshHelper.itemList;

        if (refreshHelper.isListEmpty) {
          return PageBlankView(
            title: 'signal.provider.blank.title'.tr,
            subTitle: 'signal.provider.blank.subTitle'.tr,
            imageSvg: Assets.panaIllustFinanceApp,
          ).center();
        }

        return ListView.separated(
          itemCount: lists.length,
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          separatorBuilder: (_, __) => const Divider(),
          itemBuilder: (_, index) {
            final currItem = lists[index];

            return ListTile(
              visualDensity: VisualDensity.compact,
              leading: Stack(
                children: [
                  DefaultImageNetwork(
                    imageUrl: currItem.displayImage,
                    width: 40,
                    height: 40,
                  ).clipRRect(all: Dimens.borderRadius).padding(all: 4),
                  Visibility(
                    visible: currItem.signalProviderType.id == 2,
                    child: const DefaultImageAsset(
                      asset: Assets.premiumIconImg,
                      width: 14,
                      height: 14,
                    ).positioned(top: 0, left: 0),
                  )
                ],
              ),
              title: Text(
                currItem.name,
                style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
              ),
              trailing: Obx(
                () => Visibility(
                  visible: controller.showDeleteButton.value,
                  child: manageItem(
                    item: currItem,
                    onTap: () => controller.onDeleteProvider(
                      idProvider: currItem.id.toString(),
                      nickname: currItem.name,
                    ),
                  ),
                ),
              ),
              onTap: () => SignalRoutes.goToProviderMasterDetail(
                currItem.id.toString(),
              ),
            ).opacity(currItem.status.id == StatusUtil.pendingDelete ? .5 : 1);
          },
        );
      }),
    );
  }

  Widget manageItem({
    required ProviderDetailEntity item,
    VoidCallback? onTap,
  }) {
    final isPendingDelete = item.status.id == 5;

    final icon = isPendingDelete
        ? const DefaultImageAsset(
            asset: Assets.dataPendingImg,
            color: GicColors.black3,
            width: 24,
            height: 24,
          )
        : SvgPicture.asset(
            Assets.bIconlyDelete,
            colorFilter:
                const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
            width: 24,
            height: 24,
          );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        const SizedBox(width: 4),
        Text(
          isPendingDelete ? 'enum.pending'.tr : 'btnDelete'.tr,
          style: GicTextStyle.caption1.copyWith(
            color: isPendingDelete ? GicColors.black3 : GicColors.orange1,
          ),
        ),
      ],
    ).padding(horizontal: 8, vertical: 8).ripple().gestures(
          onTap: isPendingDelete ? null : onTap,
        );
  }
}
