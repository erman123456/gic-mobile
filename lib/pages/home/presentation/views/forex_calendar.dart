import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/forex_calendar/presentation/views/calendar_item.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:styled_widget/styled_widget.dart';

class ForexCalendar extends GetView<HomeController> {
  const ForexCalendar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final events = controller.forexCalendarHelper;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'home.forexCalendarTitle'.tr,
              style: GicTextStyle.h5.copyWith(color: GicColors.black),
              textAlign: TextAlign.start,
            ),
            const Spacer(),
            TextButton(
              onPressed: () => Get.toNamed(Routes.forexCalendar),
              child: Text('btnSeeMore'.tr),
            ),
          ],
        ).padding(left: 14, right: 8),
        Obx(
          () {
            if (events.isListEmpty) {
              return Text('error.dataNotFound'.tr).alignment(Alignment.center);
            }
            if (events.isFirstLoad.value) {
              return const CircularProgressIndicator().center();
            }
            return ListView.separated(
              itemCount: min(5, events.itemList.length),
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, index) {
                final currItem = events.itemList[index];
                final isEven = index.isEven;
                return CalendarItem(currItem: currItem, isEven: isEven);
              },
            );
          },
        ),
      ],
    );
  }

  Widget __textDefault({required String text}) {
    return Text(
      text,
      style: GicTextStyle.caption2.copyWith(color: GicColors.black2),
    ).center();
  }
}
