import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';

class GlobalNotificationItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;
  final String url;
  final bool isRead;
  final bool isTextOverflow;

  const GlobalNotificationItem({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.url,
    required this.isRead,
    required this.isTextOverflow,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GicTextStyle.h6.copyWith(color: GicColors.orange1),
          overflow: isTextOverflow == true ? TextOverflow.ellipsis : null,
        ).width(280.w),
        const SizedBox(height: 8),
        DefaultImageNetwork(
          imageUrl: url,
          fit: BoxFit.cover,
        ).aspectRatio(aspectRatio: 2 / 1).clipRRect(all: Dimens.borderRadius),
        const SizedBox(height: 8),
        DefaultHtmlWidget(
          htmlData: subtitle,
          style: const {},
        ),
        const SizedBox(height: 4),
        Text(
          time,
          style: GicTextStyle.caption2.copyWith(color: GicColors.black3),
        ).alignment(Alignment.bottomLeft),
      ],
    );
  }
}
