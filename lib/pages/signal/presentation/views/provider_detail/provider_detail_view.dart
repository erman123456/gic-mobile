import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_detail_controller.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_button.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

import 'activity_section.dart';
import 'description.dart';
import 'header.dart';

class ProviderDetailView extends GetView<ProviderDetailController> {
  const ProviderDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: 'Signal'.tr,
        actions: [
          Obx(
            () {
              final data = controller.detailData.value;

              return Visibility(
                visible: data?.isProviderOwner ?? false,
                child: DefaultAppBar.actionButton(
                  svgPath: Assets.lIconlyEditSquare,
                  onTap: () =>
                      SignalRoutes.goToEditProviderProfile(data?.id.toString() ?? ''),
                ),
              );
            },
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 12),
          Obx(
            () => (controller.isLoading.value)
                ? const DefaultShimmer(height: 64).padding(horizontal: 12)
                : const ProviderDetailHeader(),
          ),
          const SizedBox(height: 16),
          const MasterDetailDescription(),
          _buildBtnAction().padding(vertical: 12),
          const Divider(height: 1),
          _buildTabDetail().height(500.h),
        ],
      ),
    );
  }

  Widget _buildBtnAction() {
    return Row(
      children: [
        Expanded(
          child: Obx(
            () {
              final data = controller.detailData.value;
              if (data == null) {
                return const DefaultShimmer(height: 36);
              }

              if (data.isProviderOwner) {
                return Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: GicColors.orange1),
                        ),
                        child: Text('signal.manage.title'.tr),
                        onPressed: () => SignalRoutes.goToManageSignal(
                          controller.idProvider,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          textStyle: GicTextStyle.h6,
                        ),
                        child: Text('signal.createSignal'.tr),
                        onPressed: () => SignalRoutes.goToCreateSignal(
                          data.id.toString(),
                        ),
                      ),
                    )
                  ],
                );
              }

              final btnLabel = data.isSubscribePending
                  ? 'Pending'
                  : data.isSubscribed
                      ? 'signal.btnUnsubscribe'.tr
                      : 'signal.btnSubscribe'.tr;

              return [
                // DefaultButton(
                //   isActive: false,
                //   label: 'socialTrade.shareProfile'.tr,
                //   onPressed: () => Get.to(ShareProfileProviderView(
                //     data: data,
                //   )),
                // ).expanded(),
                const SizedBox(width: 8),
                DefaultButton(
                  isActive: !data.isSubscribed,
                  label: btnLabel,
                  isDisabled: data.isSubscribePending,
                  onPressed: data.isSubscribePending
                      ? null
                      : () => data.isSubscribed
                          ? controller.onTapUnsubscribe()
                          : controller.onTapSubscribe(),
                ).expanded(),
              ].toRow();
            },
          ),
        ),
      ],
    ).padding(horizontal: 14);
  }

  Widget _buildTabDetail() {
    return DefaultTabController(
      length: 1,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          flexibleSpace: TabBar(
            tabs: [
              Tab(text: 'signal.latestSignal'.tr),
            ],
          ),
        ),
        body: const TabBarView(
          physics: NeverScrollableScrollPhysics(),
          children: [
            ActivitySection(),
          ],
        ),
      ),
    );
  }
}
