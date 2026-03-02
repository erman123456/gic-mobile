import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:jiffy/jiffy.dart';
import 'package:styled_widget/styled_widget.dart';

class ActivityListTile extends StatelessWidget {
  const ActivityListTile({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.dateTime,
    required this.onTap,
  }) : super(key: key);

  final String imageUrl;
  final String title;
  final String subtitle;
  final String dateTime;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      isThreeLine: true,
      onTap: onTap,
      leading: CachedNetworkImage(
        width: 82.w,
        height: 72.h,
        imageUrl: imageUrl,
        fit: BoxFit.cover,
        alignment: Alignment.center,
        placeholder: (_, __) => const DefaultShimmer(),
        errorWidget: (_, __, ___) => SvgPicture.asset(
          Assets.lIconlyImage,
          width: 64,
          height: 64,
        ),
      ).clipRRect(all: 8),
      title: Text(
        title,
        style: GicTextStyle.caption1.copyWith(color: GicColors.black),
      ),
      subtitle: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            subtitle,
            style: GicTextStyle.h6.copyWith(color: GicColors.black),
          ),
          const SizedBox(height: 8),
          Text(
            Jiffy(dateTime).yMMMdjm,
            style: GicTextStyle.label.copyWith(
              color: GicColors.black2,
            ),
          ),
        ],
      ),
    );
  }
}
