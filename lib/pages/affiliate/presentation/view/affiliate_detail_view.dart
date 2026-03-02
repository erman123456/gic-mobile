import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/affiliate/presentation/controllers/affiliate_detail_controller.dart';
import 'package:gic_mobile/pages/affiliate/presentation/view/affiliate_detail_filter.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:horizontal_data_table/horizontal_data_table.dart';
import 'package:scroll_indicator/scroll_indicator.dart';
import 'package:styled_widget/styled_widget.dart';

class AffiliateDetailView extends GetView<AffiliateDetailController> {
  const AffiliateDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: '${'affiliate.bar1'.tr} ${controller.level}',
      ),
      body: _buildBody()
          .padding(
            horizontal: Dimens.horizontalPadding,
            vertical: Dimens.verticalPadding,
          )
          .safeArea(),
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Detail Downline'.tr,
              style: GicTextStyle.h5,
            ),
            Text(
              'Filter'.tr,
              style: GicTextStyle.label.copyWith(color: GicColors.orange1),
            ).gestures(
                onTap: () => Get.bottomSheet(const AffiliateDetailFilter())),
          ],
        ),
        const SizedBox(height: 12),
        _buildHeader(),
        const SizedBox(height: 12),
        _buildTable().expanded(),
        const SizedBox(height: 12),
        Obx(() {
          final horizontalCtrl = controller.tableHorizontalScrollCtrl.value;
          if (horizontalCtrl == null) {
            return const SizedBox();
          }

          return ScrollIndicator(
            scrollController: horizontalCtrl,
            height: 5,
            indicatorWidth: 64,
            width: Get.width - ((Dimens.horizontalPadding * 2) + 64),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimens.borderRadius),
              color: GicColors.black4,
            ),
            indicatorDecoration: const BoxDecoration(color: GicColors.orange1),
          );
        }),
      ],
    );
  }

  Widget _blueBg({required Widget child}) {
    return Styled.widget(child: child)
        .padding(horizontal: 16, vertical: 12)
        .decorated(
          color: GicColors.blue1,
          borderRadius: BorderRadius.circular(Dimens.borderRadius),
        );
  }

  Widget _buildHeader() {
    return _blueBg(
      child: Row(
        children: [
          Text(
            '${'Total Bonus Level'.tr} ${controller.level}',
            style: GicTextStyle.caption1.copyWith(color: Colors.white),
          ),
          const Spacer(),
          Obx(
            () {
              if (controller.isFirstLoading.value) {
                return const DefaultShimmer(width: 82, height: 18);
              }

              return Text(
                '${controller.totalBonus.value.toPriceFormat()} GICT',
                textAlign: TextAlign.end,
                style: GicTextStyle.caption1.copyWith(color: Colors.white),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _tableTextHeader(
    String label,
    double width, {
    bool isLast = false,
    bool isFirst = false,
  }) {
    final leftPadding = isFirst ? 16.0 : null;
    final rightPadding = isLast ? 16.0 : null;

    final leftRadius = isFirst ? Dimens.borderRadius : null;
    final rightRadius = isLast ? Dimens.borderRadius : null;

    return Text(
      label,
      style: GicTextStyle.label.copyWith(color: Colors.white),
      textAlign: TextAlign.center,
    )
        .width(width)
        .padding(
          vertical: 12,
          left: leftPadding,
          right: rightPadding,
        )
        .backgroundColor(GicColors.blue1)
        .clipRRect(
          bottomLeft: leftRadius,
          topLeft: leftRadius,
          bottomRight: rightRadius,
          topRight: rightRadius,
        );
  }

  Widget _tableTextBody(
    String label,
    double width, {
    TextStyle? textStyle,
    Alignment alignment = Alignment.center,
  }) =>
      Text(
        label,
        style: textStyle ?? GicTextStyle.body5,
      ).alignment(alignment).width(width).padding(vertical: 4);

  Widget _buildTable() {
    final tableWidth = <double>[
      26.sp,
      280.sp,
      125.sp,
      120.sp,
      180.sp,
      180.sp,
    ];

    final sumTableWidth =
        tableWidth.reduce((sum, curr) => sum + curr) + (16 * 2);

    return Obx(
      () => HorizontalDataTable(
        htdRefreshController: controller.hdtRefreshCtrl,
        enablePullToRefresh: true,
        refreshIndicator: const ClassicHeader(),
        onRefresh: () => controller.refreshDetailTable(),
        enablePullToLoadNewData: true,
        loadIndicator: const ClassicFooter(),
        onLoad: () => controller.loadNewDataDetailTable(),
        onScrollControllerReady: (
          verticalController,
          horizontalController,
        ) {
          controller.tableHorizontalScrollCtrl.value = horizontalController;
          controller.tableVerticalScrollCtrl.value = verticalController;
        },
        rightHandSideColumnWidth: sumTableWidth,
        leftHandSideColumnWidth: 0,
        leftSideItemBuilder: (_, i) => Text('$i').padding(vertical: 12), // hack biar enggak scroll ke atas
        leftHandSideColBackgroundColor: Colors.transparent,
        elevation: 0,
        verticalScrollbarStyle: const ScrollbarStyle(thickness: 0),
        horizontalScrollbarStyle: const ScrollbarStyle(thickness: 0),
        itemCount: controller.isFirstLoading.value
            ? 25
            : controller.detailAffiliateList.length,
        isFixedHeader: true,
        headerWidgets: [
          const SizedBox(), // skip paling kiri
          _tableTextHeader('No'.tr, tableWidth[0], isFirst: true),
          _tableTextHeader('Email'.tr, tableWidth[1]),
          _tableTextHeader('Total Bonus (GICT)'.tr, tableWidth[2]),
          _tableTextHeader('Trader Affiliate (GICT)'.tr, tableWidth[3]),
          _tableTextHeader('Market Maker Affiliate (GICT)'.tr, tableWidth[4]),
          _tableTextHeader('Market Maker Fee (GICT)'.tr, tableWidth[5],
              isLast: true),
        ],
        rightSideItemBuilder: (_, index) {
          if (controller.isFirstLoading.value) {
            return const DefaultShimmer(height: 38).padding(vertical: 2);
          }

          if (controller.detailAffiliateList.isEmpty) {
            return Text('Empty'.tr);
          }

          final currItem = controller.detailAffiliateList[index];
          return Row(
            children: [
              _tableTextBody(
                '${index + 1}',
                tableWidth[0],
              ),
              _tableTextBody(
                currItem.email,
                tableWidth[1] - 8,
                textStyle: GicTextStyle.body5.copyWith(
                  color: GicColors.blue1,
                  decoration: TextDecoration.underline,
                ),
                alignment: Alignment.centerLeft,
              ).padding(vertical: 8, left: 8).ripple().gestures(
                    onTap: () => controller.goToDownlineHistory(
                      currItem.email,
                    ),
                  ),
              _tableTextBody(
                currItem.total.toPriceFormat(),
                tableWidth[2],
              ),
              _tableTextBody(
                currItem.traderAffiliate.toPriceFormat(),
                tableWidth[3],
              ),
              _tableTextBody(
                currItem.marketMakerAffiliate.toPriceFormat(),
                tableWidth[4],
              ),
              _tableTextBody(
                currItem.marketMakerFee.toPriceFormat(),
                tableWidth[5],
              ),
            ],
          ).padding(horizontal: 16).backgroundColor(
              index % 2 == 0 ? GicColors.black5 : Colors.white);
        },
      ),
    );
  }
}
