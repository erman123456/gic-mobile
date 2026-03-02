import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

import 'utils.dart';

/// Show menu item
/// The trailing priority is [trailingWidget] > [isUploadImage] > [trailingText]
/// Don't forget to set [imagePath] if [isUploadImage] is TRUE
class DefaultMenuItem extends StatelessWidget {
  final String titleText;
  final Widget? titleWidget;
  final String trailingText;
  final Widget? leadingWidget;
  final Widget? trailingWidget;
  final Color? trailingTextColor;
  final VoidCallback? onTap;
  final bool showDivider;
  final bool showArrow;
  final Color? arrowColor;
  final EdgeInsetsGeometry? contentPadding;
  final bool isUploadImage;
  final String? imagePath;

  const DefaultMenuItem({
    Key? key,
    this.titleText = '',
    this.titleWidget,
    this.trailingText = '',
    this.trailingWidget,
    this.trailingTextColor,
    this.leadingWidget,
    this.onTap,
    this.showDivider = true,
    this.showArrow = true,
    this.arrowColor,
    this.contentPadding,
    this.isUploadImage = false,
    this.imagePath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          onTap: onTap,
          title: titleWidget ?? _buildTitleText(),
          trailing: trailingWidget ??
              (isUploadImage
                  ? _imagePreviewIcon(imagePath)
                  : _buildTrailingText()),
          leading: leadingWidget,
          contentPadding: contentPadding,
        ),
        Visibility(visible: showDivider, child: const Divider(height: 1)),
      ],
    );
  }

  Widget _buildTitleText() {
    return Text(
      titleText,
      style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
    );
  }

  Widget _buildTrailingText() {
    final List<Widget> trailingIcon = showArrow
        ? [
            const SizedBox(width: 6),
            SvgPicture.asset(
              Assets.lIconlyArrowRight2,
              width: 20,
              height: 20,
              colorFilter:
                  ColorFilter.mode(arrowColor ?? Colors.black, BlendMode.srcIn),
            ),
          ]
        : [];

    final textColor = trailingTextColor ??
        (onTap == null ? GicColors.black3 : GicColors.orange1);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          trailingText,
          style: GicTextStyle.caption1.copyWith(color: textColor),
        ),
        ...trailingIcon,
      ],
    );
  }

  Widget _imagePreviewIcon(String? imageUri) {
    if (imageUri == null || imageUri.isEmpty) {
      return SvgPicture.asset(
        Assets.lIconlyCamera,
        colorFilter: const ColorFilter.mode(GicColors.black2, BlendMode.srcIn),
      ).padding(all: 16);
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          Assets.lIconlyShow,
          colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
        ).padding(all: 16).ripple().gestures(
              onTap: () => showImagePreview(imageUri),
            ),
        SvgPicture.asset(
          Assets.lIconlyCamera,
          colorFilter: const ColorFilter.mode(GicColors.black2, BlendMode.srcIn),
        ).padding(all: 16),
      ],
    );
  }
}
