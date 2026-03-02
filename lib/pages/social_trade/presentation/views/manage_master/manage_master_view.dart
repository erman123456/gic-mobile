import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_account_entity.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/manage_master_controller.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:gic_mobile/shared/status_utils.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_tooltip.dart';
import 'package:styled_widget/styled_widget.dart';

class ManageMasterView extends GetView<ManageMasterController> {
  const ManageMasterView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: 'gicTrade.manageMaster'.tr,
        actions: actions(),
      ),
      body: _buildBody(),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          onTap: () => controller.onTapFormMaster(),
          isLoading: controller.waitFormMaster.isTrue,
          label: 'gicTrade.manageMaster.addMasterAccount'.tr,
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      final lists = controller.masterAccountList;
      if (controller.isShimmer.value) {
        return const CircularProgressIndicator().center();
      } else {
        if (lists.isEmpty) {
          return Center(
            child: PageBlankView(
              title: 'socialTrade.nothing.title'.tr,
              subTitle: 'socialTrade.nothing.subTitle'.tr,
              imageSvg: Assets.panaIllustFinanceApp,
            ),
          );
        } else {
          return SizedBox(
            child: ListView.builder(
              itemCount: lists.length,
              itemBuilder: (context, index) {
                final currItem = lists[index];
                return _item(
                  item: currItem,
                  onTap: currItem.status == 2
                      ? () => Get.toNamed(
                            SocialTradeRoutes.detailMaster(
                              currItem.id.toString(),
                            ),
                          )
                      : null,
                ).opacity(currItem.status == 2 ? 1 : 0.7);
              },
            ),
          ).marginOnly(top: 2);
        }
      }
    });
  }

  Widget _item({
    required MasterAccountEntity item,
    VoidCallback? onTap,
  }) {
    return Obx(() {
      final trailing = controller.showDeleteButton.value && item.status == 2
          ? TextButton(
              onPressed: () => controller.onDeleteMaster(item.id.toString()),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    Assets.bIconlyDelete,
                    colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
                    width: 24,
                    height: 24,
                  ),
                  const SizedBox(width: 8),
                  Text('btnDelete'.tr),
                ],
              ),
            )
          : DefaultTooltip(
              isMessage: item.status == StatusUtil.rejected,
              message: item.rejectMsg,
              child: Text(
                StatusUtil.getStatusInfo(item.status),
                style: TextStyle(color: StatusUtil.getStatusColor(item.status)),
              ),
            );

      return Column(
        children: <Widget>[
          ListTile(
            leading: DefaultImageNetwork(
              imageUrl: item.image,
              width: 32,
              height: 32,
            ).clipRRect(all: 8),
            title: Text(
              '${item.accountName} - ${item.accountNumber}',
              style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
            ),
            trailing: trailing,
            onTap: onTap,
          ),
          const Divider()
        ],
      );
    });
  }

  List<Widget> actions() {
    return [
      PopupMenuButton<int>(
        offset: const Offset(0, 56),
        icon: SvgPicture.asset(
          Assets.lIconlyVectorPoint3,
          width: 15,
          height: 15,
          colorFilter: const ColorFilter.mode(GicColors.black1, BlendMode.srcIn),
        ),
        onSelected: (selectedIndex) {
          // final isAuthenticated =
          //     Get.find<AuthTokenService>().isAuthenticated.value;
          // if (!isAuthenticated) {
          //   Get.toNamed(Routes.login);
          //   return;
          // }

          switch (selectedIndex) {
            case 1:
              Get.toNamed(SocialTradeRoutes.followerList());
              break;
            case 2:
              controller.showDeleteButton.toggle();
              break;
          }
        },
        itemBuilder: (_) => [
          PopupMenuItem(
            value: 1,
            child: Text(
              'socialTrade.followerList.title'.tr,
              style: GicTextStyle.caption1.copyWith(
                color: GicColors.black2,
              ),
            ),
          ),
          PopupMenuItem(
            value: 2,
            child: Text(
              'socialTrade.deleteMasterMenu'.tr,
              style: GicTextStyle.caption1.copyWith(
                color: GicColors.black2,
              ),
            ),
          )
        ],
      ),
    ];
  }
}
