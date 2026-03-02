import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_detail_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/status_follow_entity.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/master_detail_controller.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/master_detail/activity.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/master_detail/activity_detail/activity_section.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/master_detail/advanced_static.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/master_detail/general_section.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_button.dart';
import 'package:gic_mobile/shared/widget/outline_button.dart';
import 'package:gic_mobile/shared/widget/show_dialog.dart';
import 'package:graphic/graphic.dart';
import 'package:share_plus/share_plus.dart';
import 'package:styled_widget/styled_widget.dart';

import 'description.dart';
import 'header.dart';

class MasterDetailView extends GetView<MasterDetailController> {
  const MasterDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: 'Profile Master'.tr,
        actions: [
          Obx(
            () => Visibility(
              visible: controller.isUserOwnMaster.value == true &&
                  controller.detailData.value?.baseData.status == 2,
              child: SvgPicture.asset(
                Assets.share,
                colorFilter: const ColorFilter.mode(GicColors.black1, BlendMode.srcIn),
                width: 24,
                height: 24,
              ).marginSymmetric(horizontal: 10).ripple().gestures(onTap: () {
                AnalyticsHandler.logEvent(name: 'trc_gic_social_trade_share');

                final baseData = controller.detailData.value?.baseData;
                final shareUrl = baseData?.shareProfileUrl;
                shareUrl == null
                    ? null
                    : Share.share(
                        shareUrl,
                        subject: baseData?.shareProfileSubject ?? '',
                      );
              }),
            ),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      final detailData = controller.detailData.value;
      if (detailData == null) {
        return const CircularProgressIndicator().center();
      }

      return SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 12),
            const MasterDetailHeader(),
            const MasterDetailDescription(),
            _buildBtnAction(detailData).padding(vertical: 12),
            const Divider(thickness: 2).padding(vertical: 10),
            _chart(detailData),
            const Divider(thickness: 2).padding(top: 30, bottom: 10),
            AdvancedStatic(list: detailData.advancedStatistics),
            const Divider(thickness: 2),
            const Activity(),
            // _buildTabDetail().constrained(minHeight: .5.sh, maxHeight: .65.sh),
          ],
        ),
      );
    });
  }

  Widget _buildBtnAction(MasterDetailEntity detailData) {
    final subscribeFeeType = detailData.baseData.followFeeType;
    return [
      controller.isUserOwnMaster.value == true
          ? _buildBtnActionOwner()
          : _buildBtnActionFollower(),
      Row(
        children: [
          const SizedBox().expanded(flex: 1),
          [
            Text(
              'Monthly fee : ${detailData.baseData.subscriberFee} GICT',
              style: GicTextStyle.body5,
            ),
            Visibility(
              visible: subscribeFeeType.id == 2,
              child: Text(
                '(Profit Sharing: ${detailData.baseData.profitSharingPercentage}%)',
                style: GicTextStyle.body5.copyWith(color: GicColors.green),
              ),
            ),
          ]
              .toColumn(crossAxisAlignment: CrossAxisAlignment.center)
              .expanded(flex: 1),
        ],
      ).padding(horizontal: 16),
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.end);
  }

  Widget _buildBtnActionOwner() {
    final status = controller.detailData.value?.baseData.status;
    return Row(
      children: [
        Expanded(
          child: DefaultButton(
            label: 'socialTrade.btnFeeUpdate'.tr,
            onPressed: () => status == 1
                ? null
                : SocialTradeRoutes.goToMasterUpdateFee(controller.id),
            isActive: false,
            isDisabled: status == 1,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: DefaultButton(
            label: 'socialTrade.btnUpdateProfile'.tr,
            onPressed: () => status == 1
                ? null
                : SocialTradeRoutes.goToUpdateInfoMaster(controller.id),
            isDisabled: status == 1,
          ),
        ),
      ],
    ).padding(horizontal: 14);
  }

  Widget _buildBtnActionFollower() {
    return Row(
      children: [
        Expanded(
          child: _buildBtnShareProfile(),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Obx(
            () {
              final followStatus = controller.statusFollowMaster.value;
              final accountName =
                  controller.detailData.value?.baseData.accountName ?? '';

              if (followStatus == null) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(textStyle: GicTextStyle.h6),
                  onPressed: () async {
                    await Get.offNamedUntil(
                      Routes.login,
                      ModalRoute.withName(
                        SocialTradeRoutes.detailMaster(
                          controller.id.toString(),
                        ),
                      ),
                    );
                    if (AuthTokenService.to.isAuthenticatedValue) {
                      controller.getStatusFollow();
                    }
                  },
                  child: Text('socialTrade.followBtn'.tr),
                );
              }

              switch (followStatus) {
                case FollowStatus.following:
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(textStyle: GicTextStyle.h6),
                    onPressed: () async => Get.dialog(
                      ShowDialog(
                        label1: 'socialTrade.unfollow.dialog.body'
                            .trParams({'masterName': accountName}),
                        textColor1: GicColors.black1,
                        width: 200,
                        height: 190,
                        onTap: () async {
                          Get.back();
                          await controller.unfollowMaster(
                              int.tryParse(controller.id) ?? -1);
                        },
                      ),
                    ),
                    child: Text('socialTrade.unfollowBtn'.tr),
                  );

                case FollowStatus.notFollowing:
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(textStyle: GicTextStyle.h6),
                    onPressed: () => UserInfoUtils().nextUserJourney(
                      journeyCompleteCallback: () => Get.toNamed(
                        SocialTradeRoutes.followMaster(controller.id),
                        arguments: {'item': null},
                      ),
                    ),
                    child: Text('socialTrade.followBtn'.tr),
                  );

                case FollowStatus.onProcess:
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(textStyle: GicTextStyle.h6),
                    onPressed: null,
                    child: Text('socialTrade.pending'.tr),
                  );
              }
            },
          ),
        ),
      ],
    ).padding(horizontal: 14);
  }

  Widget _buildBtnShareProfile() {
    return GicOutlineButton(
      label: 'socialTrade.shareProfile'.tr,
      paddingVertical: 8.h,
      paddingHorizontal: 24.w,
      isActive: true,
      onTap: () {
        AnalyticsHandler.logEvent(name: 'trc_gic_social_trade_share');

        final baseData = controller.detailData.value?.baseData;
        final shareUrl = baseData?.shareProfileUrl;
        shareUrl == null
            ? null
            : Share.share(
                shareUrl,
                subject: baseData?.shareProfileSubject ?? '',
              );
      },
    );
  }

  Widget _buildTabDetail() {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          flexibleSpace: TabBar(
            tabs: [
              Tab(text: 'General'.tr),
              Tab(text: 'socialTrade.activity'.tr),
            ],
          ),
        ),
        body: const TabBarView(
          physics: NeverScrollableScrollPhysics(),
          children: [
            GeneralSection(),
            ActivitySection(),
          ],
        ),
      ),
    );
  }

  Widget _chart(MasterDetailEntity detailData) {
    final dailyChart = detailData.dailyChart.chartData
        .map(
          (e) => {
            'label': e.label.replaceFirst(',', ',\n'),
            'gain': e.gain,
          },
        )
        .toList();

    final monthChart = detailData.monthlyChart.chartData
        .map(
          (e) => {
            'label': e.label.replaceFirst(',', ',\n'),
            'gain': e.gain,
          },
        )
        .toList();
    final chartSelected = controller.chartSelected.value;
    final noDataChart = [
      {'label': 'Jan', 'gain': 10},
      {'label': 'Feb', 'gain': 11},
      {'label': 'Apr', 'gain': 12},
      {'label': 'Mei', 'gain': 11},
      {'label': 'Jun', 'gain': 12},
      {'label': 'Jul', 'gain': 11},
    ];
    final isNoData =
        chartSelected == 0 ? dailyChart.isEmpty : monthChart.isEmpty;

    final dataChart = chartSelected == 0
        ? isNoData
            ? noDataChart
            : dailyChart
        : isNoData
            ? noDataChart
            : monthChart;
    return [
      [
        Text(
          'label.gainChart'.tr,
          style: GicTextStyle.h5.copyWith(color: GicColors.orange1),
        ),
        const SizedBox(width: 10),
        Text('(${'label.growth'.tr})', style: GicTextStyle.h6),
      ].toRow(),
      const SizedBox(height: 10),
      GridView.count(
        scrollDirection: Axis.horizontal,
        crossAxisCount: 1,
        mainAxisSpacing: 10,
        childAspectRatio: 0.3,
        children: List.generate(
          2,
          (index) => DefaultButton(
            label: index == 0 ? 'btnDaily'.tr : 'btnMonthly'.tr,
            onPressed: () {
              controller.chartSelected.value = index;
            },
            isActive: chartSelected == index,
          ),
        ),
      ).height(35),
      Container(
        alignment: Alignment.topRight,
        child: _buildGainText(detailData.baseData.gain),
      ),
      Stack(
        children: [
          Visibility(
            visible: isNoData,
            child: Text('message.noGraphData'.tr,
                    style: GicTextStyle.body4.copyWith(color: GicColors.black3))
                .center()
                .padding(top: 10),
          ),
          Chart(
            rebuild: true,
            data: dataChart,
            variables: {
              'label': Variable(
                accessor: (Map map) => map['label'] as String,
              ),
              'gain': Variable(
                accessor: (Map map) => map['gain'] as num,
                scale: LinearScale(
                  min: isNoData ? 9 : null,
                  max: isNoData ? 15 : null,
                ),
              ),
            },
            elements: [
              AreaElement(
                gradient: GradientAttr(
                    value: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    isNoData ? GicColors.black4 : Colors.blue,
                    Colors.white,
                  ],
                )),
              ),
              LineElement(
                color: ColorAttr(
                    value: isNoData ? GicColors.black3 : Colors.blueAccent),
              ),
              PointElement(
                color: ColorAttr(
                    value: isNoData ? GicColors.black3 : Colors.blueAccent),
              ),
            ],
            axes: [
              Defaults.horizontalAxis,
              Defaults.horizontalAxis,
            ],
          ).height(150),
        ],
      ),
    ].toColumn(mainAxisSize: MainAxisSize.min).padding(horizontal: 16);
  }

  Widget _buildGainText(String gain) {
    final gainColor = gain[0] == '+' ? GicColors.green : GicColors.red;

    return Text(
      gain,
      style: GicTextStyle.h5.copyWith(color: gainColor),
    );
  }
}
