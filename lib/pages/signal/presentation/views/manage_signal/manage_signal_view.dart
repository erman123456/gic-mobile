import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/manage_signal_controller.dart';
import 'package:gic_mobile/pages/signal/presentation/views/manage_signal/create_signal_view.dart';
import 'package:gic_mobile/pages/signal/presentation/views/manage_signal/manage_signal_item.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class ManageSignalView extends GetView<ManageSignalController> {
  const ManageSignalView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'signal.manage.title'.tr),
      body: Obx(
        () => _buildBody(),
      ),
      bottomNavigationBar: DefaultSubmitButton(
        label: 'btnCreateSignal'.tr,
        onTap: () => Get.to(const CreateSignalView()),
      ),
    );
  }

  Widget _buildBody() {
    final detailData = controller.detailData.value;
    if (detailData == null) {
      return ListView.builder(
        physics: const ClampingScrollPhysics(),
        shrinkWrap: true,
        itemCount: 10,
        itemBuilder: (context, index) {
          return const DefaultShimmer(
            width: 50,
            height: 50,
          ).marginOnly(top: 8);
        },
      ).marginAll(16);
    }
    final refreshHelper = controller.signalPostHelper;
    return SmartRefresher(
      key: refreshHelper.globalKey,
      controller: refreshHelper.refreshCtrl,
      enablePullDown: true,
      enablePullUp: true,
      onLoading: () => refreshHelper.loadMore(),
      onRefresh: () => refreshHelper.refresh(),
      child: Obx(() {
        if (refreshHelper.isFirstLoad.isTrue) {
          return const SizedBox();
        }

        if (refreshHelper.itemList.isEmpty && refreshHelper.isNotProcessing) {
          return _emptyHistory();
        }

        return ListView.separated(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemCount: refreshHelper.itemList.length,
          itemBuilder: (_, i) {
            final currItem = refreshHelper.itemList[i];
            final idPost = currItem.id;
            return ManageMasterItem(currItem,
                    isEdit: currItem.isCanEdit,
                    onTapEdit: () => controller.editSignalPost(idPost))
                .padding(vertical: 4)
                .ripple()
                .gestures(
                  onTap: () => SignalRoutes.goToPostDetail(idPost.toString()),
                );
          },
        );
      }),
    );
  }

  Widget _emptyHistory() {
    return Center(
      child: PageBlankView(
        title: 'openTrade.nothing.title'.tr,
        subTitle: 'openTrade.nothing.subTitle'.tr,
        imageSvg: Assets.panaIllustInvestmentData,
        width: 200,
        height: 200,
      ),
    ).marginOnly(bottom: 16);
  }
}
