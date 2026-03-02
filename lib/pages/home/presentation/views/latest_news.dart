import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/home/domain/entity/slide_entity.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_webview.dart';
import 'package:jiffy/jiffy.dart';
import 'package:scroll_snap_list/scroll_snap_list.dart';
import 'package:styled_widget/styled_widget.dart';

class LatestNews extends GetView<HomeController> {
  const LatestNews({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Text(
              'home.latestAnalysis'.tr,
              style: GicTextStyle.h5.copyWith(color: GicColors.black),
              textAlign: TextAlign.start,
            ),
            const Spacer(),
            TextButton(
              onPressed: () => controller.goToAllNews(),
              child: Text('btnSeeMore'.tr),
            )
          ],
        ).padding(left: 14, right: 8),
        Obx(() {
          return ScrollSnapList(
            itemCount: controller.listNews.length,
            itemSize: 264,
            onReachEnd: () =>
                controller.isNewsLastList ? null : controller.getNews(),
            onItemFocus: (_) {},
            focusOnItemTap: false,
            selectedItemAnchor: SelectedItemAnchor.START,
            itemBuilder: (_, i) => _newsItem(controller.listNews[i]),
          );
        }).height(200),
      ],
    );
  }

  Widget _newsItem(SlideItem newsItem) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          clipBehavior: Clip.antiAlias,
          margin: EdgeInsets.zero,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: DefaultImageNetwork(
            imageUrl: newsItem.imageUrl,
            fit: BoxFit.cover,
            width: 240,
            height: 120,
          ),
        ).padding(bottom: 8),
        Flexible(
          child: Text(
            newsItem.title,
            style: GicTextStyle.h6,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          Jiffy(newsItem.publishedAt).fromNow(),
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ),
      ],
    ).width(240).padding(horizontal: 4, top: 4).ripple().gestures(
      onTap: () {
        // AppsFlyerConfig.logEvent('content_view', {
        //   'content_name': 'Title: ' + newsItem.title,
        //   'content_type': 'analisa_view_detail',
        // });
        Get.to(
          () => DefaultWebview(
            url: newsItem.link,
            isJavascriptUnrestricted: true,
            title: 'News',
          ),
        );
      },
    ).padding(horizontal: 8, bottom: 8);
  }
}
