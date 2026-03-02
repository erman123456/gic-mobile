import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/ecn_spread_list_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:horizontal_data_table/horizontal_data_table.dart';
import 'package:styled_widget/styled_widget.dart';

class SpreadListView extends GetView<EcnSpreadListController> {
  const SpreadListView({Key? key}) : super(key: key);

  static final descriptionWidth = .7.sw;
  static final valueWidth = .3.sw;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'gicTrade.ecn.minimumSpreadList'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      final hdtController = controller.hdtControllerHelper;

      return HorizontalDataTable(
        htdRefreshController: hdtController.hdtCtrl,
        enablePullToRefresh: true,
        refreshIndicator: const ClassicHeader(),
        onRefresh: () => hdtController.refresh(),
        enablePullToLoadNewData: true,
        loadIndicator: const ClassicFooter(),
        onLoad: () => hdtController.loadMore(),
        rightHandSideColumnWidth: descriptionWidth + valueWidth,
        leftHandSideColumnWidth: 0,
        leftSideItemBuilder: (_, i) => Text('$i').padding(vertical: 8),
        leftHandSideColBackgroundColor: Colors.transparent,
        elevation: 0,
        verticalScrollbarStyle: const ScrollbarStyle(thickness: 2),
        horizontalScrollbarStyle: const ScrollbarStyle(thickness: 0),
        itemCount: hdtController.itemList.length,
        isFixedHeader: true,
        headerWidgets: [
          const SizedBox(), // skip paling kiri
          Text(
            'Description',
            style: GicTextStyle.label.copyWith(color: Colors.white),
            textAlign: TextAlign.center,
          )
              .padding(horizontal: 16, vertical: 8)
              .backgroundColor(GicColors.orange1)
              .width(descriptionWidth),
          Text(
            'Spread',
            style: GicTextStyle.label.copyWith(color: Colors.white),
            textAlign: TextAlign.center,
          )
              .padding(horizontal: 16, vertical: 8)
              .backgroundColor(GicColors.orange1)
              .width(valueWidth),
        ],
        rightSideItemBuilder: (_, index) {
          if (hdtController.itemList.isEmpty) {
            return Text('Empty'.tr);
          }

          final currItem = hdtController.itemList[index];
          return Row(
            children: [
              Text(currItem.description)
                  .padding(horizontal: 16, vertical: 8)
                  .width(descriptionWidth)
                  .border(all: 1, color: GicColors.black5),
              Text(currItem.minSpreadValue, textAlign: TextAlign.center)
                  .padding(horizontal: 16, vertical: 8)
                  .width(valueWidth)
                  .border(all: 1, color: GicColors.black5),
            ],
          ).width(1.sw);
        },
      );
    });
  }
}
