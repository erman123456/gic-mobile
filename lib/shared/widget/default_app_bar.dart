import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class DefaultAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? titleWidget;
  final bool isTransparent;
  final bool hideBackButton;

  final List<Widget>? actions;

  @override
  final Size preferredSize;

  const DefaultAppBar({
    Key? key,
    this.title = '',
    this.isTransparent = false,
    this.hideBackButton = false,
    this.titleWidget,
    this.preferredSize = const Size.fromHeight(Dimens.appBarHeight),
    this.actions,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      elevation: isTransparent ? 0 : 1,
      backgroundColor: GicColors.white,
      leading: Visibility(
        visible: !hideBackButton,
        child: IconButton(
          icon: SvgPicture.asset(
            Platform.isIOS ? Assets.lIconlyArrowLeft2 : Assets.lIconlyArrowLeft,
            colorFilter:
                const ColorFilter.mode(GicColors.black1, BlendMode.srcIn),
            width: 24,
            height: 24,
          ),
          onPressed: () => Get.back(),
        ),
      ),
      title: titleWidget ??
          Text(
            title,
            style: GicTextStyle.caption1.copyWith(color: GicColors.black),
            overflow: TextOverflow.ellipsis,
          ),
      actions: actions,
    );
  }

  static Widget actionButton({
    required String svgPath,
    required VoidCallback? onTap,
    bool isDark = false,
    double size = 15,
  }) {
    final iconColor = isDark ? GicColors.white : const Color(0xFF25282B);

    return SvgPicture.asset(
      svgPath,
      colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
      width: size,
      height: size,
    ).marginSymmetric(horizontal: 10).ripple().gestures(onTap: onTap);
  }
}
