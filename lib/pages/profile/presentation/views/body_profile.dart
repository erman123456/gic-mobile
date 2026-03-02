import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';

class BodyProfile extends StatelessWidget {
  final String title;
  final String iconPath;
  final String? leadingText;
  final VoidCallback? onTap;

  const BodyProfile({
    Key? key,
    required this.title,
    required this.iconPath,
    this.leadingText,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget trailingWidget = const Icon(Icons.keyboard_arrow_right);
    if (leadingText != null) {
      trailingWidget = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(leadingText ?? ''),
          const SizedBox(width: 8),
          trailingWidget,
        ],
      );
    }

    return ListTile(
      leading: SvgPicture.asset(
        iconPath,
        colorFilter: const ColorFilter.mode(GicColors.black1, BlendMode.srcIn),
      ),
      title: Text(
        title,
        style: GicTextStyle.caption1.copyWith(color: GicColors.black1),
      ),
      onTap: onTap,
      trailing: trailingWidget,
      // isThreeLine: true,
    );
  }
}
