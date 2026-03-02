import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_rx/src/rx_typedefs/rx_typedefs.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

class TaskSuccessView extends StatelessWidget {
  final String appBarTitle;
  final bool disableBackButton;
  final String iconPath;
  final bool isPngImage;
  final String text1;
  final String text2;
  final String text3;
  final Color textColor2;
  final Color textColor3;
  final String textButton;
  final Callback onTapButton;

  const TaskSuccessView({
    Key? key,
    required this.appBarTitle,
    this.disableBackButton = false,
    required this.iconPath,
    this.isPngImage = false,
    required this.text1,
    required this.text2,
    this.text3 = '',
    this.textColor2 = GicColors.black2,
    this.textColor3 = GicColors.black1,
    required this.textButton,
    required this.onTapButton,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => !disableBackButton,
      child: Scaffold(
        appBar: DefaultAppBar(
          title: appBarTitle,
          hideBackButton: disableBackButton,
        ),
        body: _buildBody().center(),
        bottomNavigationBar: DefaultSubmitButton(
          label: textButton,
          onTap: onTapButton,
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        isPngImage
            ? DefaultImageAsset(
                asset: iconPath,
                width: 244,
                height: 244,
                boxFit: BoxFit.contain,
              )
            : SvgPicture.asset(
                iconPath,
                width: 244,
                height: 244,
                fit: BoxFit.contain,
              ),
        const SizedBox(height: 12),
        Text(
          text1,
          textAlign: TextAlign.center,
          style: GicTextStyle.body2.copyWith(color: GicColors.black2),
        ),
        const SizedBox(height: 16),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: '$text2 ',
            style: GicTextStyle.caption1.copyWith(color: textColor2),
            children: [
              TextSpan(
                text: text3,
                style: GicTextStyle.caption1.copyWith(color: textColor3),
              ),
            ],
          ),
        ),
      ],
    ).padding(horizontal: 48);
  }
}
