import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_entity.dart';
import 'package:gic_mobile/routes/route_group/competition_routes.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:steps_indicator/steps_indicator.dart';
import 'package:styled_widget/styled_widget.dart';

class BannerCard extends StatelessWidget {
  final CompetitionEntity data;

  const BannerCard({
    Key? key,
    required this.data,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const DefaultImageAsset(
          asset: Assets.memphis,
          alignment: Alignment.center,
        ),
        _descriptionCard(),
        const Align(
          alignment: Alignment.topRight,
          child: DefaultImageAsset(
            asset: Assets.trophy,
            width: 120,
            height: 120,
          ),
        ).gestures(
          onTap: () => CompetitionRoutes.goToDetail(
            idCompetition: data.id.toString(),
          ),
        ),
      ],
    ).constrained(minHeight: 180, maxHeight: 210);
  }

  Widget _descriptionCard() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoSizeText(
          data.sessionName,
          style: GicTextStyle.h6.copyWith(color: GicColors.white),
        ),
        const SizedBox(height: 16),
        __line(),
        AutoSizeText(
          data.displayDescription,
          style: GicTextStyle.h8.copyWith(color: GicColors.white),
        ),
        const Divider(),
        [
          [
            AutoSizeText(
              data.hasStarted
                  ? 'competition.period'.tr
                  : 'competition.startingSoon'.tr,
              style: GicTextStyle.caption1.copyWith(color: GicColors.white),
            ),
            AutoSizeText(
              '${data.startDate.toJiffy().MMMd} - ${data.endDate.toJiffy().yMMMMd}',
              style: GicTextStyle.caption1.copyWith(color: GicColors.white),
            ),
          ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
          AutoSizeText(
            data.hasStarted
                ? 'competition.ongoing'.tr
                : 'competition.startingSoon'.tr,
            style: GicTextStyle.h6.copyWith(
              color: GicColors.orange1,
              fontWeight: FontWeight.bold,
            ),
          )
              .padding(vertical: 8, horizontal: 20)
              .ripple(splashColor: GicColors.orange1.withOpacity(.4))
              .gestures(
                onTap: () => CompetitionRoutes.goToDetail(
                  idCompetition: data.id.toString(),
                ),
              )
              .decorated(
                borderRadius: BorderRadius.circular(4),
                color: Colors.white,
              )
        ].toRow(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
        ),
      ],
    )
        .padding(all: 16)
        .ripple()
        .gestures(
          onTap: () => CompetitionRoutes.goToDetail(
            idCompetition: data.id.toString(),
          ),
        )
        .decorated(
          borderRadius: BorderRadius.circular(10),
          gradient: const LinearGradient(
            stops: [0.1, 0.9, 0.1],
            colors: [Color(0xFFFF361B), Color(0xFFFF6600), Color(0xFFFF6600)],
          ),
          image: const DecorationImage(
            image: AssetImage(Assets.gicTransparent),
            scale: 1.2,
          ),
        )
        .padding(horizontal: 16, vertical: 16);
  }

  Widget __line() {
    return StepsIndicator(
      selectedStep: data.displayCurrentValue - 1,
      nbSteps: data.displayMaxValue,
      selectedStepColorOut: GicColors.orange2,
      selectedStepColorIn: GicColors.orange2,
      doneStepColor: GicColors.orange2,
      doneLineColor: GicColors.orange2,
      undoneLineColor: GicColors.white,
      unselectedStepColorOut: GicColors.white,
      unselectedStepColorIn: GicColors.white,
      lineLength: .8.sw / data.displayMaxValue,
      doneStepSize: 4,
      unselectedStepSize: 5,
      selectedStepSize: 14,
    ).width(.7.sw);
  }
}
