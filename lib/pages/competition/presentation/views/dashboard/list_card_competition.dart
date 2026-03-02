import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_entity.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/dashboard_controller.dart';
import 'package:gic_mobile/routes/route_group/competition_routes.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/outline_button.dart';
import 'package:styled_widget/styled_widget.dart';

class ListCardCompetition extends GetView<DashboardController> {
  final List<CompetitionEntity> listCompetition;

  const ListCardCompetition({
    Key? key,
    required this.listCompetition,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => controller.getCompetitionList(),
      child: ListView.builder(
        itemCount: listCompetition.length,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shrinkWrap: true,
        physics: const ClampingScrollPhysics(),
        itemBuilder: (_, index) => _cardItem(listCompetition[index]),
      ),
    ).decorated(
      image: const DecorationImage(
        image: AssetImage(Assets.bgListCompetitionCard),
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _cardItem(CompetitionEntity data) {
    return [
      AutoSizeText(
        data.sessionName,
        style: GicTextStyle.h6.copyWith(color: GicColors.orange1),
      ),
      const Divider(
        color: GicColors.black3,
      ).padding(top: 12, bottom: 8),
      [
        [
          AutoSizeText(
            'competition.period'.tr,
            style: GicTextStyle.h7.copyWith(color: GicColors.black2),
          ).padding(bottom: 4),
          AutoSizeText(
            '${data.startDate.toJiffy().MMMd} - ${data.endDate.toJiffy().yMMMMd}',
            style: GicTextStyle.h7.copyWith(color: GicColors.black2),
          ),
        ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
        GicOutlineButton(
          label: 'btnJoinNow'.tr,
          onTap: () => CompetitionRoutes.goToDetail(
            idCompetition: data.id.toString(),
          ),
        ),
      ].toRow(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween)
    ]
        .toColumn(crossAxisAlignment: CrossAxisAlignment.start)
        .padding(all: 16)
        .ripple()
        .gestures(
          onTap: () => CompetitionRoutes.goToDetail(
            idCompetition: data.id.toString(),
          ),
        )
        .decorated(
      color: Colors.white.withOpacity(.9),
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(.1), blurRadius: 8)
      ],
    ).padding(vertical: 8, horizontal: 10);
  }
}
