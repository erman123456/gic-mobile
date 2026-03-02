import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_participant_entity.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/detail_controller.dart';
import 'package:gic_mobile/routes/route_group/competition_routes.dart';
import 'package:gic_mobile/shared/widget/default_button.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class CompetitionAccountCard extends GetView<DetailController> {
  final CompetitionParticipantEntity dataValue;

  const CompetitionAccountCard({required this.dataValue, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return [
      AutoSizeText(
        'competition.myAccount'.tr,
        style: GicTextStyle.h6,
      ),
      _banner().padding(vertical: 8),
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start);
  }

  Widget _banner() {
    return [
      Styled.widget(
        child: const DefaultImageAsset(
          asset: Assets.bgOrangeAbstract,
          boxFit: BoxFit.cover,
        ),
      ).width(double.infinity).height(120).clipRRect(all: 8),
      Table(
        columnWidths: const <int, TableColumnWidth>{
          1: FixedColumnWidth(150),
        },
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        children: [
          TableRow(
            children: [
              __descriptionCard(),
              __photo(),
            ],
          ),
        ],
      ).padding(vertical: 10),
      __buttonAction().padding(top: 130),
    ].toStack();
  }

  Widget __descriptionCard() {
    return [
      AutoSizeText(
        dataValue.nickname,
        style: GicTextStyle.caption1.copyWith(color: GicColors.white),
      ),
      AutoSizeText(
        dataValue.finalRoi,
        style: GicTextStyle.h4.copyWith(color: GicColors.white),
      ).padding(vertical: 6),
      [
        Visibility(
          visible: dataValue.position >= 1,
          child: AutoSizeText(
            'competition.myAcc.position'.trParams({
              'position': '${dataValue.position}',
            }),
            style: GicTextStyle.h6.copyWith(color: GicColors.white),
          ).padding(right: 18),
        ),
        AutoSizeText(
          dataValue.competitionCategory?.name ?? '',
          style: GicTextStyle.h6.copyWith(color: GicColors.white),
        ),
      ].toRow()
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start).padding(left: 16);
  }

  Widget __photo() {
    return SizedBox(
      height: 100,
      child: [
        const DefaultImageAsset(
          asset: Assets.gicTransparent,
          width: 128,
          height: 128,
        ).center(),
        DefaultImageNetwork(
          imageUrl: dataValue.profileImage,
          height: 64,
          width: 64,
        ).clipOval().center(),
      ].toStack(),
    );
  }

  Widget __buttonAction() {
    return [
      DefaultButton(
        label: 'label.lihatAccount'.tr,
        onPressed: () => CompetitionRoutes.goToMyAccount(
            idCompetition: controller.competitionId),
        isActive: false,
      ).expanded(),
      const SizedBox(width: 8),
      DefaultButton(
        isDisabled: !dataValue.isCanReset,
        label: 'Reset Equity',
        onPressed: dataValue.isCanReset
            ? () => CompetitionRoutes.goToResetEquity(
                idCompetition: controller.competitionId)
            : null,
      ).expanded(),
    ].toRow();
  }
}
