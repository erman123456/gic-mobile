import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:styled_widget/styled_widget.dart';

class NotificationItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;
  final String url;
  final bool isRead;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const NotificationItem({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.url,
    required this.isRead,
    required this.onTap,
    required this.onLongPress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final color = isRead ? GicColors.black2 : GicColors.orange1;

    return LayoutGrid(
      columnSizes: [24.w.px, auto],
      rowSizes: [18.h.px, 32.h.px, 18.h.px],
      children: [
        Styled.widget(
          child: SvgPicture.network(
            url,
            width: 14,
            height: 14,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
        ).alignment(Alignment.centerLeft),
        Text(
          title,
          style: GicTextStyle.h6.copyWith(color: color),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ).width(280.w),
        const SizedBox.shrink(),
        Text(
          subtitle,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
        ),
        const SizedBox.shrink(),
        Text(
          time,
          style: GicTextStyle.caption1.copyWith(color: GicColors.black3),
        ).alignment(Alignment.bottomLeft),
      ],
    )
        .padding(
          vertical: 8.w,
        )
        .ripple()
        .gestures(
          onTap: onTap,
          onLongPress:
              AuthTokenService().isAuthenticatedValue ? onLongPress : null,
        );
  }
}
