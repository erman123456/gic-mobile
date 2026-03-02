import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_setting_entity.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/detail_controller.dart';
import 'package:gic_mobile/shared/widget/default_button.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:gic_mobile/shared/extension_function.dart';

class CompetitionBanner extends GetView<DetailController> {
  final CompetitionSettingEntity dataValue;
  final VoidCallback? onTapJoin;

  const CompetitionBanner({
    Key? key,
    required this.dataValue,
    this.onTapJoin,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return [
      DefaultImageNetwork(
        imageUrl: dataValue.image,
        height: 200,
      ).center(),
      Text(
        dataValue.title,
        style: GicTextStyle.h5,
        textAlign: TextAlign.center,
      ).center().padding(vertical: 5),
      const SizedBox(height: 16),
      _startEndDate(
        startDate: dataValue.startDate,
        endDate: dataValue.endDate,
        hasStarted: dataValue.hasStarted,
      ),
      const SizedBox(height: 16),
      Row(
        children: [
          Visibility(
            visible: dataValue.isCanJoin && !dataValue.haveJoined,
            child: DefaultButton(
              label: 'btnJoinNow'.tr,
              isActive: false,
              onPressed: onTapJoin,
            ).expanded(),
          ),
          Visibility(
            visible: dataValue.isCanJoin && !dataValue.haveJoined,
            child: const SizedBox(width: 8),
          ),
          DefaultButton(
            label: 'competition.leaderboard'.tr,
            onPressed: () => controller.scrollToLeaderboard(),
          ).expanded(),
        ],
      ),
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.center);
  }

  Widget _startEndDate({
    required DateTime startDate,
    required DateTime endDate,
    required bool hasStarted,
  }) {
    final label =
        hasStarted ? 'competition.endDate'.tr : 'competition.startDate'.tr;

    final value = hasStarted
        ? dataValue.endDate.toJiffy().yMMMMd
        : dataValue.startDate.toJiffy().yMMMMd;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "$label :",
          textAlign: TextAlign.center,
          style: GicTextStyle.label,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          textAlign: TextAlign.center,
          style: GicTextStyle.h4.copyWith(
            color: GicColors.black2,
          ),
        ),
      ],
    ).width(double.infinity);
  }
}
