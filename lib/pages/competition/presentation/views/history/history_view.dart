import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_history_entity.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/history_controller.dart';
import 'package:gic_mobile/pages/competition/presentation/views/history/graph.dart';
import 'package:gic_mobile/routes/route_group/competition_routes.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/outline_button.dart';
import 'package:styled_widget/styled_widget.dart';

class HistoryView extends GetView<HistoryController> {
  const HistoryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'competition.history.title'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return RefreshIndicator(
      onRefresh: () => controller.getHistory(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Obx(() {
            if (controller.isLoading.isTrue) {
              return const CircularProgressIndicator().center();
            }

            return Graph(
              yMin: controller.graphData.value?.yMin ?? 0,
              yMax: controller.graphData.value?.yMax ?? 0,
              xMax: controller.graphData.value?.xMax ?? 0,
              data: controller.graphData.value?.graphData ?? [],
            );
          }).height(160).padding(vertical: 16),
          const Divider(height: 8, color: GicColors.black5, thickness: 8),
          Obx(() {
            if (controller.isLoading.isTrue) {
              return ListView.builder(
                itemCount: 5,
                itemBuilder: (_, __) =>
                    const DefaultShimmer(height: 82).padding(vertical: 4),
              );
            }

            if (controller.listHistory.isEmpty) {
              return PageBlankView(
                title: 'competition.history.emptyTitle'.tr,
                subTitle: 'competition.history.emptyBody'.tr,
                imageSvg: Assets.panaIllustInvestmentData,
              ).center();
            }

            return ListView.builder(
              itemCount: controller.listHistory.length,
              itemBuilder: (_, index) => _historyItem(
                controller.listHistory[index],
              ),
            );
          }).padding(horizontal: 16, vertical: 16).expanded(),
        ],
      ),
    );
  }

  Widget _historyItem(CompetitionHistoryEntity data) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        [
          Text(
            data.seasonName,
            style: GicTextStyle.body4,
          ),
          const Spacer(),
          Text(
            '${data.startDate.toJiffy().MMMd} - ${data.endDate.toJiffy().yMMMMd}',
            style: GicTextStyle.label,
          ),
        ].toRow(),
        const Divider(color: GicColors.black4),
        LayoutGrid(
          columnSizes: [1.fr, .4.fr],
          rowSizes: [21.px, 18.px],
          children: [
            GridPlacement(
              rowSpan: 2,
              columnStart: 1,
              rowStart: 0,
              child: GicOutlineButton(
                label: data.isParticipate
                    ? 'competition.history.joined'.tr
                    : 'competition.history.missed'.tr,
                paddingHorizontal: 8,
                paddingVertical: 6,
                backgroundColor: Colors.white,
                fontWeight: FontWeight.bold,
                isActive: data.isParticipate,
                onTap: () => CompetitionRoutes.goToDetail(
                  idCompetition: data.competitionId.toString(),
                ),
              ).alignment(Alignment.centerRight),
            ),
            Text('${'label.rank'.tr} ${data.position}'),
            Text(data.roi),
          ],
        ),
      ],
    )
        .padding(horizontal: 16, vertical: 8)
        .ripple()
        .gestures(
          onTap: () => CompetitionRoutes.goToDetail(
            idCompetition: data.competitionId.toString(),
          ),
        )
        .decorated(
          color: GicColors.black5,
          borderRadius: BorderRadius.circular(8),
        )
        .padding(vertical: 4);
  }
}
