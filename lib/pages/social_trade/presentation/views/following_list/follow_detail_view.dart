import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/following_list_controller.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

class FollowDetailView extends GetView<FollowingListController> {
  const FollowDetailView({Key? key}) : super(key: key);

  static final labelTextStyle =
      GicTextStyle.label.copyWith(color: GicColors.black3);
  static final valueTextStyle = GicTextStyle.label;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'socialTrade.followingList.title'.tr),
      body: _buildBody(),
      bottomNavigationBar: DefaultSubmitButton(
        onTap: () async {
          await SocialTradeRoutes.updateFollowMethod(
            controller.followDetail.value!.id.toString(),
            controller.followDetail.value!.masterId.toString(),
          );

          await controller.getList();
          controller.followDetail.value = controller.followList
              .firstWhere((e) => e.id == controller.followDetail.value?.id);
        },
        label: 'btnEdit'.tr,
      ),
    );
  }

  Widget _buildBody() {
    final item = controller.followDetail.value;
    return [
      [
        DefaultImageNetwork(imageUrl: item!.image, width: 36, height: 36)
            .clipRRect(all: 6)
            .alignment(Alignment.topCenter),
        const SizedBox(width: 16),
        Text(
          item.masterAccountName,
          style: GicTextStyle.caption1,
        ).padding(bottom: 4, horizontal: 28),
        Visibility(
          visible: item.isVerified,
          child: SvgPicture.asset(Assets.blueCheck).padding(horizontal: 8),
        ),
      ]
          .toRow(mainAxisAlignment: MainAxisAlignment.center)
          .padding(
              horizontal: Dimens.horizontalPadding,
              vertical: Dimens.verticalPadding)
          .decorated(
            color: GicColors.black5,
            borderRadius: BorderRadius.circular(8),
          )
          .padding(
              horizontal: Dimens.horizontalPadding,
              vertical: Dimens.verticalPadding),
      _buildInfo()
          .padding(
              horizontal: Dimens.horizontalPadding,
              vertical: Dimens.verticalPadding)
          .decorated(
            color: GicColors.black5,
            borderRadius: BorderRadius.circular(8),
          )
          .padding(
              horizontal: Dimens.horizontalPadding,
              vertical: Dimens.verticalPadding),
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start);
  }

  Widget _buildInfo() {
    return Obx(() {
      final item = controller.followDetail.value;
      return IntrinsicHeight(
        child: [
          [
            // Text('socialTrade.gain'.tr, style: labelTextStyle),
            Text('Server'.tr, style: labelTextStyle),
            Text('socialTrade.feeType'.tr, style: labelTextStyle),
            Text('wallet.total'.tr, style: labelTextStyle),
            Text('socialTrade.followingList.option'.tr, style: labelTextStyle),
            Text('form.accountNumberLabel'.tr, style: labelTextStyle),
            Text('socialTrade.followingList.method'.tr, style: labelTextStyle),
            Text('socialTrade.followerList.followDate'.tr,
                style: labelTextStyle),
          ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
          const VerticalDivider(
            color: GicColors.black4,
            thickness: 1,
          ).padding(horizontal: 16),
          [
            // Text(item.gain,
            //     style: valueTextStyle.copyWith(color: gainTextColor(item.gain))),
            Text(item!.masterServer, style: valueTextStyle),
            Text(item.feeType, style: valueTextStyle),
            Text(item.feeValue, style: valueTextStyle),
            Text(item.smFollowMethodName, style: valueTextStyle),
            Text(item.masterAccountNumber, style: valueTextStyle),
            Text(item.followType, style: valueTextStyle),
            Text(item.lastFollowAt.toJiffy().yMMMMd, style: valueTextStyle),
          ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
        ].toRow(),
      );
    });
  }

  Color gainTextColor(String? value) {
    return (value ?? '').isNegative() ? GicColors.red : GicColors.green;
  }
}
