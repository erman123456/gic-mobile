import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/signal_controller.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_and_provider_list/post_item.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/card_expansion_tile.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class PostList extends GetView<SignalController> {
  const PostList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _postList();
  }

  Widget _postList() {
    final postRefresh = controller.postRefresh;
    return SmartRefresher(
      enablePullDown: true,
      enablePullUp: true,
      onLoading: () => postRefresh.loadMore(),
      onRefresh: () => postRefresh.refresh(),
      controller: postRefresh.refreshCtrl,
      child: Obx(() {
        if (postRefresh.itemList.isEmpty &&
            !postRefresh.refreshCtrl.isLoading &&
            !postRefresh.refreshCtrl.isRefresh) {
          return PageBlankView(
            title: 'signal.noSignalPost'.tr,
            subTitle: '',
            imageSvg: Assets.panaIllustNoData,
            width: 200,
            height: 200,
          ).center();
        }

        return ListView.separated(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          separatorBuilder: (_, __) => const Divider(thickness: 6),
          itemCount: postRefresh.itemList.length,
          itemBuilder: (_, i) {
            final currItem = postRefresh.itemList[i];
            return PostItem(
              currItem,
              onTapSubscribe: () => controller.onTapSubscribe(
                currItem.signalProvider?.id.toString() ?? '',
              ),
              onTapShare: () => controller.sharePost(currItem),
              onTapLike: () => controller.likeToggle(currItem.id),
            ).ripple().gestures(
                  onTap: () => SignalRoutes.goToPostDetail(
                    currItem.id.toString(),
                  ),
                );
          },
        );
      }),
    ).constrained(minHeight: 300, maxHeight: .7.sh);
  }

  Widget _faq() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'label.questions'.tr,
          textAlign: TextAlign.left,
          style: GicTextStyle.h5.copyWith(color: GicColors.black),
        ),
        const SizedBox(height: 16),
        ListView.builder(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: controller.faqLists.length,
          itemBuilder: (context, index) {
            final currItem = controller.faqLists[index];
            return CardExpansionTile(
              title: currItem.title,
              children: [
                DefaultHtmlWidget(
                  htmlData: currItem.body,
                  style: {
                    "html": Style(
                      color: GicColors.black2,
                      fontFamily: FontFamily.roboto,
                    ),
                  },
                ).marginOnly(bottom: 12, left: 16),
              ],
            ).marginOnly(bottom: 12);
          },
        ).marginOnly(bottom: 20),
      ],
    );
  }
}
