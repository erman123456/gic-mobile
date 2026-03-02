import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class NewsWidget extends StatelessWidget {
  final String image;
  final String title;
  final String subTitle;
  final String times;
  final VoidCallback? onTap;

  const NewsWidget({
    Key? key,
    required this.image,
    required this.title,
    this.subTitle = '',
    required this.times,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: SizedBox(
                width: 104,
                height: 72,
                child: DefaultImageNetwork(
                  imageUrl: image,
                  fit: BoxFit.cover,
                  errorHeight: 64,
                  errorWidth: 64,
                ),
              ),
            ).marginOnly(right: 12),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GicTextStyle.h6.copyWith(color: GicColors.black),
                  ),
                  Text(
                    subTitle,
                    style: GicTextStyle.h6.copyWith(color: GicColors.black1),
                  ),
                  Text(
                    times,
                    style: GicTextStyle.label.copyWith(color: GicColors.black2),
                  ),
                ],
              ),
            ),
          ],
        ).ripple().gestures(onTap: onTap),
      ],
    ).padding(horizontal: 16);
  }
}
