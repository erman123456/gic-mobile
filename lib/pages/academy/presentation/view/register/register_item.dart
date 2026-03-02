import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/academy/domain/entity/schedule_class_speaker_entity.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';

class RegisterItem extends StatelessWidget {
  final String image;
  final String title;
  final String level;
  final String date;
  final String venue;
  final String time;
  final String description;
  final VoidCallback? onTap;
  final List<ScheduleClassSpeakerEntity> academyScheduleClassSpeaker;

  const RegisterItem({
    Key? key,
    required this.image,
    required this.title,
    required this.level,
    required this.date,
    required this.venue,
    required this.time,
    required this.description,
    required this.onTap,
    required this.academyScheduleClassSpeaker,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // final extension = image.split('.').last;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DefaultImageNetwork(
            imageUrl: image,
            fit: BoxFit.cover,
            width: 388,
            height: 227,
          ),
          Text(
            title,
            style: GicTextStyle.h4.copyWith(color: GicColors.black1),
          ).marginOnly(top: 16),
          Row(
            children: [
              // sheet 1
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Level',
                    style: GicTextStyle.h6.copyWith(color: GicColors.black1),
                  ),
                  Text(
                    level,
                    style: GicTextStyle.h6.copyWith(color: GicColors.orange1),
                  ).marginOnly(top: 4),
                  Text(
                    'Venue',
                    style: GicTextStyle.h6.copyWith(color: GicColors.black1),
                  ).marginOnly(top: 16),
                  Text(
                    venue,
                    style: GicTextStyle.h6.copyWith(color: GicColors.orange1),
                  ).marginOnly(top: 4),
                ],
              ),
              const Spacer(),
              // sheet 2
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'academy.date'.tr,
                    style: GicTextStyle.h6.copyWith(color: GicColors.black1),
                  ),
                  Text(
                    date,
                    style: GicTextStyle.h6.copyWith(color: GicColors.orange1),
                  ).marginOnly(top: 4),
                  Text(
                    'academy.time'.tr,
                    style: GicTextStyle.h6.copyWith(color: GicColors.black1),
                  ).marginOnly(top: 16),
                  Text(
                    time,
                    style: GicTextStyle.h6.copyWith(color: GicColors.orange1),
                  ).marginOnly(top: 4),
                ],
              ),
            ],
          ).marginOnly(top: 13),
          // speakers
          Text(
            'Speakers',
            style: GicTextStyle.h6.copyWith(color: GicColors.black1),
          ).marginOnly(top: 16),

          ListView.builder(
            physics: const ClampingScrollPhysics(),
            shrinkWrap: true,
            itemCount: academyScheduleClassSpeaker.length,
            itemBuilder: (context, index) {
              final currItem = academyScheduleClassSpeaker[index];
              final position = currItem.position.toString();
              return RichText(
                textAlign: TextAlign.left,
                text: TextSpan(
                  text: currItem.name.toString(),
                  style:
                      GicTextStyle.caption1.copyWith(color: GicColors.orange1),
                  recognizer: TapGestureRecognizer()..onTap = () {},
                  children: [
                    TextSpan(
                      text: ', $position',
                      style: GicTextStyle.caption1
                          .copyWith(color: GicColors.black2),
                    ),
                  ],
                ),
              ).marginOnly(top: 4);
            },
          ),

          Text(
            'academy.description'.tr,
            style: GicTextStyle.h6.copyWith(color: GicColors.black1),
          ).marginOnly(top: 16),
          Text(
            description,
            style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
          ).marginOnly(top: 4),
        ],
      ).marginOnly(left: 16, right: 16, top: 16),
    );
  }
}
