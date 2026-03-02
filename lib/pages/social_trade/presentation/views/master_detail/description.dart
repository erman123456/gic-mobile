import 'package:flutter/material.dart' hide VerticalDivider;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_detail_entity.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/response_update_fee/description.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../controllers/master_detail_controller.dart';
import '../vertical_divider.dart';

class MasterDetailDescription extends GetView<MasterDetailController> {
  const MasterDetailDescription({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final detailData = controller.detailData.value;
      if (detailData == null) {
        return const CircularProgressIndicator().center();
      }
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(thickness: 2).padding(vertical: 10),
          Description(
              follower: detailData.baseData.follower.toString(),
              gain: detailData.baseData.gain,
              drawdown: detailData.baseData.drawdown,
              followerVoid: controller.isUserOwnMaster.value == true &&
                      detailData.baseData.status == 2
                  ? () => SocialTradeRoutes.goToListFollower(
                        idMaster: controller.id,
                      )
                  : null),
          const Divider(thickness: 2).padding(vertical: 10),
          Text(
            detailData.baseData.description,
            style: GicTextStyle.caption1,
          ).alignment(Alignment.centerLeft),
          const Divider(thickness: 2).padding(vertical: 10),
          const SizedBox(height: 6),
          _recommended(detailData.recommended),
          const SizedBox(height: 6),
          const Divider(thickness: 2).padding(vertical: 10),
        ],
      ).padding(horizontal: 14);
    });
  }

  Widget _username() {
    return Obx(
      () {
        final detailData = controller.detailData.value;
        if (detailData == null) {
          return const DefaultShimmer(height: 12);
        }

        return Row(
          children: [
            Text(detailData.baseData.accountName, style: GicTextStyle.h6),
            Visibility(
              visible: detailData.baseData.isVerified,
              child: SvgPicture.asset(Assets.blueCheck).padding(horizontal: 8),
            ),
            const VerticalDivider(),
            Text(detailData.baseData.reputation, style: GicTextStyle.h6)
                .padding(left: 8),
          ],
        );
      },
    );
  }

  Widget _recommended(RecommendedEntity item) {
    return [
      Text(
        'label.recommended'.tr,
        style: GicTextStyle.h6.copyWith(color: GicColors.orange1),
      ),
      const SizedBox(height: 10),
      [
        label(),
        const SizedBox(width: 20),
        value(item),
      ].toRow(),
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start);
  }

  Widget label() {
    return [
      Text(
        '• ${'socialTrade.equityRecommended'.tr}',
        style: GicTextStyle.body5.copyWith(color: GicColors.black2),
      ),
      Text(
        '• ${'socialTrade.recommendedFollowMethod'.tr}',
        style: GicTextStyle.body5.copyWith(color: GicColors.black2),
      ),
      Text(
        '• ${'socialTrade.recommendedFollowingOption'.tr}',
        style: GicTextStyle.body5.copyWith(color: GicColors.black2),
      ),
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start);
  }

  Widget value(RecommendedEntity item) {
    return [
      Text(
        ': ${item.followEquity} GICT',
        style: GicTextStyle.body5.copyWith(color: GicColors.black2),
      ),
      Text(
        ': ${item.followMethod}',
        style: GicTextStyle.body5.copyWith(color: GicColors.black2),
      ),
      Text(
        ': ${item.followingOption.name}',
        style: GicTextStyle.body5.copyWith(color: GicColors.black2),
      ),
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start);
  }
}
