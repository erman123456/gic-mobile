import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/home/domain/entity/popup_entity.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_webview.dart';
import 'package:styled_widget/styled_widget.dart';

import 'popup_detail_view.dart';

class PopUpView extends StatelessWidget {
  final RxList<PopUpEntity> popupList;

  const PopUpView({
    Key? key,
    required this.popupList,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Stack(
        children: [
          for (var i = 0; i < popupList.length; i++)
            [
              Container(
                alignment: Alignment.topRight,
                child: SvgPicture.asset(
                  Assets.failCircle,
                  width: 30,
                  height: 30,
                ),
              ).ripple().gestures(
                    onTap: () => popupList.length == 1
                        ? Get.back()
                        : popupList.removeAt(i),
                  ),
              const SizedBox(height: 10),
              DefaultImageNetwork(
                imageUrl: popupList[i].bannerImage,
                width: .8.sw,
                height: .5.sh,
                fit: BoxFit.contain,
              ).gestures(onTap: () => onTapDetail(popupList[i], i)),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () => onTapDetail(popupList[i], i),
                style:
                    ElevatedButton.styleFrom(backgroundColor: GicColors.white),
                child: Text(
                  'label.checkNow'.tr,
                  style:
                      GicTextStyle.button1.copyWith(color: GicColors.orange1),
                ),
              ).width(double.infinity),
            ]
                .toColumn(mainAxisAlignment: MainAxisAlignment.center)
                .padding(horizontal: 0.1.sw),
        ],
      ),
    );
  }

  Future<void> onTapDetail(PopUpEntity item, int index) async {
    if (popupList.length == 1) {
      Get.back();
    }

    popupList.removeAt(index);

    item.isWebview
        ? Get.to(
            () => DefaultWebview(
              url: item.webviewUrl,
              title: 'Detail Promo',
              isJavascriptUnrestricted: true,
            ),
          )
        : Get.to(() => PopUpDetailView(data: item));
  }
}
