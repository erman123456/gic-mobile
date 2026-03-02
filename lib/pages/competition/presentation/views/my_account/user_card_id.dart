import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_participant_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/account_detail_entity.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class UserCardId extends StatelessWidget {
  final CompetitionParticipantEntity data;
  final AccountDetailEntity tradeUserData;

  const UserCardId({
    Key? key,
    required this.data,
    required this.tradeUserData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget topDownLabel(
      String label,
      String value, {
      Color headerColor = GicColors.black5,
      Color valueColor = GicColors.white,
    }) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: GicTextStyle.caption2.copyWith(color: headerColor),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GicTextStyle.h6.copyWith(color: valueColor),
          ),
        ],
      );
    }

    final topCard = Stack(
      children: [
        LayoutGrid(
          columnSizes: [1.fr, 1.fr],
          rowSizes: [1.fr, 1.fr],
          rowGap: 32,
          columnGap: .2.sw,
          children: [
            Visibility(
              visible: data.position >= 1,
              child: Text(
                'competition.myAcc.position'.trParams({
                  'position': data.position.toString(),
                }),
                style: GicTextStyle.caption1.copyWith(color: Colors.white),
              ).center(),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'ID'.tr,
                  style: GicTextStyle.caption1
                      .copyWith(color: Colors.white.withOpacity(.8)),
                ),
                const SizedBox(width: 8),
                Text(
                  data.competitionTradeAccount.accountNumber.toString(),
                  style: GicTextStyle.caption1.copyWith(color: Colors.white),
                ),
              ],
            ).center(),
            topDownLabel(
              'Profit/Loss',
              "${tradeUserData.profit} GICT",
            ).center(),
            topDownLabel(
              'Equity',
              "${tradeUserData.equity} GICT",
            ).center(),
          ],
        ).decorated(
          borderRadius: BorderRadius.circular(8),
          image: const DecorationImage(
            image: AssetImage(Assets.bgOrangeAbstract),
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ),
        SvgPicture.asset(
          Assets.appLogo,
          colorFilter:
              ColorFilter.mode(Colors.white.withOpacity(.4), BlendMode.srcIn),
          width: 158,
          height: 158,
          fit: BoxFit.cover,
        ).center(),
        DefaultImageNetwork(
          imageUrl: data.profileImage,
          height: 98,
          width: 98,
        ).backgroundColor(Colors.white).clipOval().center(),
      ],
    ).height(148);

    return Stack(
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            topDownLabel(
              'form.nameLabel'.tr,
              data.nickname,
              headerColor: GicColors.black3,
              valueColor: GicColors.black2,
            ),
            const VerticalDivider(color: Colors.white, thickness: 1),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'ROI',
                  style:
                      GicTextStyle.caption2.copyWith(color: GicColors.black3),
                ),
                Text(
                  data.finalRoi,
                  style: GicTextStyle.h4.copyWith(color: GicColors.green),
                ),
              ],
            ),
          ],
        )
            .padding(bottom: 10, top: 24)
            .decorated(
              color: GicColors.black5,
              borderRadius: BorderRadius.circular(8),
            )
            .height(92)
            .alignment(Alignment.bottomCenter),
        topCard,
      ],
    ).height(224);
  }
}
