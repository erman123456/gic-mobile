import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:styled_widget/styled_widget.dart';

import 'master_list_item.dart';

class SocialTradeMasterList extends GetView<HomeController> {
  const SocialTradeMasterList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final listMaster = controller.listMaster;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'home.socialTradeTitle'.tr,
              style: GicTextStyle.h5.copyWith(color: GicColors.black),
              textAlign: TextAlign.start,
            ),
            // SvgPicture.asset(Assets.lIconlyRightCircle)
            //     .parent(({required child}) => StyledUtils.rippleEffect(child))
            //     .padding(left: 4)
            //     .alignment(Alignment.center)
            //     .gestures(onTap: () => Get.toNamed(SocialTradeRoutes.main())),
            const Spacer(),
            TextButton(
              onPressed: () => Get.toNamed(SocialTradeRoutes.main),
              child: Text('btnSeeMore'.tr),
            ),
          ],
        ).padding(left: 14, right: 14),
        Obx(
          () => ListView.separated(
            itemCount: listMaster.length,
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, index) {
              final currItem = listMaster[index];
              return MasterListItem(
                masterItem: currItem,
                onTap: () => Get.toNamed(
                  SocialTradeRoutes.detailMaster(currItem.id.toString()),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
