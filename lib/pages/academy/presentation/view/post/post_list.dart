import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:jiffy/jiffy.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

import 'news_widget.dart';

class PostList extends StatelessWidget {
  final RefreshControllerHelper refreshHelper;

  const PostList({required this.refreshHelper, Key? key}) : super(key: key);

  static final emptyDataWidget = Center(
    child: PageBlankView(
      width: 200,
      height: 200,
      title: 'academy.history.noData'.tr,
      imageSvg: Assets.panaIllustNoData,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SmartRefresher(
        key: refreshHelper.globalKey,
        controller: refreshHelper.refreshCtrl,
        enablePullDown: true,
        enablePullUp: true,
        onLoading: () => refreshHelper.loadMore(),
        onRefresh: () => refreshHelper.refresh(),
        child: Obx(() {
          if (refreshHelper.isListEmpty) {
            return emptyDataWidget;
          }
          if (refreshHelper.isFirstLoad.value) {
            return const CircularProgressIndicator().center();
          }
          return ListView.separated(
            physics: const ClampingScrollPhysics(),
            shrinkWrap: true,
            itemCount: refreshHelper.itemList.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final currItem = refreshHelper.itemList[index];
              return NewsWidget(
                image: currItem.image.toString(),
                title: currItem.title.toString(),
                times:
                    '${Jiffy(currItem.publishedAt.toString()).yMMMd} ${Jiffy(currItem.publishedAt.toString()).Hms}',
                onTap: () => AcademyRoutes.goToWebAcademy(
                    title: currItem.title, initialUrl: currItem.link),
              );
            },
          ).marginOnly(top: 8);
        }),
      ),
    );
  }
}
