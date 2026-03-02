import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/chart_entity.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/response_update_fee/description.dart';
import 'package:gic_mobile/shared/widget/chart_no_data.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:graphic/graphic.dart';
import 'package:styled_widget/styled_widget.dart';

class UserItem extends StatelessWidget {
  final String follower;
  final String drawdown;
  final int id;
  final String imgUrl;
  final String username;
  final String gain;
  final num followerCount;
  final bool isVerified;
  final VoidCallback? onTap;
  final ChartEntity chart;

  const UserItem({
    Key? key,
    required this.id,
    required this.imgUrl,
    required this.username,
    required this.gain,
    required this.followerCount,
    required this.isVerified,
    this.onTap,
    required this.follower,
    required this.drawdown,
    required this.chart,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return [
      [
        DefaultImageNetwork(
          imageUrl: imgUrl,
          width: 34,
          height: 34,
          fit: BoxFit.cover,
        ).clipRRect(all: 18),
        const SizedBox(width: 10),
        [
          Row(
            children: [
              Text(
                username,
                style:
                    GicTextStyle.caption1.copyWith(fontWeight: FontWeight.w500),
              ),
              const SizedBox(width: 4),
              Visibility(
                visible: isVerified,
                child:
                    SvgPicture.asset(Assets.blueCheck, width: 12, height: 12),
              ),
            ],
          ),
          Text(
            'socialTrade.gain'.tr,
            style: GicTextStyle.label.copyWith(color: GicColors.black3),
          ),
        ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
        const Spacer(),
        _buildGainText(gain),
      ].toRow(),
      _chartWidget(),
    ]
        .toColumn()
        .padding(vertical: 8, horizontal: Dimens.horizontalPadding)
        .ripple()
        .gestures(onTap: onTap);
  }

  Widget _chartWidget() {
    if (chart.chartData.isEmpty) {
      return _chartNoDataWidget();
    }
    final dailyChart =
        chart.chartData.map((e) => {'label': e.label, 'gain': e.gain}).toList();
    return [
      [
        Chart(
          data: dailyChart,
          variables: {
            'label': Variable(
              accessor: (Map map) => map['label'] as String,
            ),
            'gain': Variable(
              accessor: (Map map) => map['gain'] as num,
            ),
          },
          elements: [
            AreaElement(
              gradient: GradientAttr(
                value: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.lightBlueAccent,
                    Colors.white.withOpacity(.4),
                  ],
                ),
              ),
            ),
            LineElement(
              color: ColorAttr(value: Colors.blue),
            ),
          ],
        ).height(100),
        Container(
          color: Colors.transparent,
          width: double.infinity,
          height: 100,
        ),
      ].toStack(),
      Description(
        follower: follower,
        gain: gain,
        drawdown: drawdown,
      ),
    ].toColumn();
  }

  Widget _chartNoDataWidget() {
    return [
      const ChartNoData(),
      Description(
        follower: follower,
        gain: gain,
        drawdown: drawdown,
      ),
    ].toColumn();
  }

  Widget item(
      {required String icon, required String label, required String value}) {
    return [
      [
        SvgPicture.asset(icon),
        const SizedBox(width: 10),
        Text(value),
      ].toRow(),
      const SizedBox(height: 6),
      Text(label),
    ].toColumn();
  }

  Widget _buildGainText(String gain) {
    final gainColor = gain[0] == '+' ? GicColors.green : GicColors.red;

    return Text(
      gain,
      style: GicTextStyle.h5.copyWith(color: gainColor),
    );
  }
}
