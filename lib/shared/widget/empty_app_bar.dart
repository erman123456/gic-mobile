import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';

class EmptyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool disableBack;

  @override
  final Size preferredSize;

  const EmptyAppBar({
    Key? key,
    this.preferredSize = const Size.fromHeight(kToolbarHeight),
    this.disableBack = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      leading: Visibility(
        visible: !disableBack,
        child: IconButton(
          icon: SvgPicture.asset(Assets.lIconlyArrowLeft),
          onPressed: () => Get.back(),
        ),
      ),
    );
  }
}
