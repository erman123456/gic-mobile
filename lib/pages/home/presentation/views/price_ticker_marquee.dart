import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

import '../controllers/home_controller.dart';
import 'price_ticker.dart';

class PriceTickerMarquee extends GetView<HomeController> {
  const PriceTickerMarquee({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 10,
      scrollDirection: Axis.horizontal,
      separatorBuilder: (_, index) {
        return Container(
          width: 2,
          color: GicColors.black5,
        ).paddingSymmetric(horizontal: 4, vertical: 6);
      },
      itemBuilder: (_, index) {
        return const PriceTickerItem(
          pair: 'GICT Coin / USD',
          price: '14.599',
          isGain: true,
        ).padding(horizontal: 4);
      },
    )
        .height(30)
        .alignment(Alignment.centerLeft)
        .paddingSymmetric(horizontal: 8);
  }
}
