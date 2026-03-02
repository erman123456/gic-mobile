import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_button.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:styled_widget/styled_widget.dart';

class IosFeatureNotAvailable extends StatelessWidget {
  final String title;

  const IosFeatureNotAvailable({
    Key? key,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: title),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        DefaultImageAsset(asset: Assets.panaIllustNoConnection, height: .5.sw),
        const SizedBox(height: 28),
        Text('${'error.iosFeatureNotAvailable.title'.tr} 🙏',
            style: GicTextStyle.h4),
        const SizedBox(height: 8),
        Text(
          'error.iosFeatureNotAvailable.body'.tr,
          style: GicTextStyle.caption1.copyWith(color: GicColors.black3),
          textAlign: TextAlign.center,
        ).padding(horizontal: 21),
        const SizedBox(height: 16),
        DefaultButton(
          label: 'error.iosFeatureNotAvailable.openPortal'.tr,
          onPressed: () => Utils.openUrl('https://portal.gicindonesia.com'),
        ).constrained(maxWidth: 168),
        Text('label.or'.tr, style: GicTextStyle.caption1).padding(vertical: 42),
        Text('${'label.contact'.tr} :', style: GicTextStyle.caption1),
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(Assets.whatsapp, height: 24, width: 24),
            const SizedBox(width: 6),
            Text(
              '0817-0095-888',
              style: GicTextStyle.body3.copyWith(color: GicColors.black3),
            ),
          ],
        )
            .padding(horizontal: 16, vertical: 8) //
            .ripple()
            .gestures(onTap: () => Utils.openUrl('https://wa.me/08170095888'))
            .center(),
      ],
    );
  }
}
