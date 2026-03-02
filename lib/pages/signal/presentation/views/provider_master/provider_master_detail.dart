import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_master_detail_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_button.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

import 'activity_section.dart';
import 'description.dart';
import 'header.dart';

class ProviderMasterDetail extends GetView<ProviderMasterDetailController> {
  const ProviderMasterDetail({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: 'Signal'.tr,
        actions: [
          DefaultAppBar.actionButton(
            svgPath: Assets.lIconlyEditSquare,
            onTap: () => controller.onTapEditProvider(),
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
            () => (controller.detailData.value == null)
                ? const DefaultShimmer(height: 64).padding(horizontal: 12)
                : const ProviderDetailHeader(),
          ),
          const SizedBox(height: 16),
          Obx(() {
            final detailData = controller.detailData.value;
            if (detailData == null) {
              return Container();
            }
            return DefaultButton(
              icon: !detailData.isCanUpdate ? Assets.lIconlyLock : null,
              isDisabled: !detailData.isCanUpdate,
              label: 'btnChangeSubscriberFee'.tr,
              onPressed: detailData.isCanUpdate
                  ? () => controller.onTapChangeSubscriberFee()
                  : null,
              sizeText: GicTextStyle.h6,
            ).padding(horizontal: 16).width(double.infinity);
          }),
          const MasterDetailDescription(),
          _buildBtnAction().padding(vertical: 12),
          const Divider(height: 1),
          _buildTabDetail().height(500.h),
        ],
      ),
    );
  }

  Widget _buildBtnAction() {
    return [
      [
        Expanded(
          child: Obx(
            () {
              // biar ikut update
              controller.detailData.value;
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.max,
                children: [
                  DefaultButton(
                    label: 'signal.manage.title'.tr,
                    onPressed: () => controller.onTapManageSignal(),
                    sizeText: GicTextStyle.h6,
                    isActive: false,
                  ).expanded(),
                  const SizedBox(width: 10),
                  DefaultButton(
                    label: 'btnCreateSignal'.tr,
                    onPressed: () => controller.onTapCreateSignal(),
                    sizeText: GicTextStyle.h6,
                  ).expanded(),
                ],
              );
            },
          ),
        ),
      ].toRow(),
    ].toColumn().padding(horizontal: 14);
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
