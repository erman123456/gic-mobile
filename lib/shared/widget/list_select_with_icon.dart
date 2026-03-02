import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';

import 'default_image_network.dart';

class ListSelectWithIcon extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback? onTap;

  final double imageSize;

  const ListSelectWithIcon({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    this.isSelected = false,
    this.imageSize = 48,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: DefaultImageNetwork(
        imageUrl: imageUrl,
        width: imageSize,
        height: imageSize,
      ),
      title: Text(
        title,
        style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
      ),
      subtitle: Text(
        subtitle,
      ),
      trailing: Visibility(
        visible: isSelected,
        child: SvgPicture.asset(
          Assets.check,
          colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
        ),
      ),
      onTap: onTap,
    );
  }
}
