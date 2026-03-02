import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';

class ListViewData extends StatelessWidget {
  final String name;
  final bool isTrue;
  final VoidCallback? onTap;

  const ListViewData({
    Key? key,
    required this.name,
    this.isTrue = false,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        ListTile(
          title: Text(
            name,
            style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
          ),
          onTap: onTap,
          trailing: isTrue
              ? SvgPicture.asset(
                  Assets.check,
                  colorFilter: const ColorFilter.mode(
                    GicColors.orange1,
                    BlendMode.srcIn,
                  ),
                )
              : null,
        ),
        const Divider(),
      ],
    );
  }
}
