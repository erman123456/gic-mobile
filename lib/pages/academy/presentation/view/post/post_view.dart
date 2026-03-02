import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/academy/presentation/controller/academy_controller.dart';
import 'package:gic_mobile/pages/academy/presentation/view/post/news_widget.dart';
import 'package:gic_mobile/pages/academy/presentation/view/shimmer/shimmer_list.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_webview.dart';
import 'package:jiffy/jiffy.dart';
import 'package:styled_widget/styled_widget.dart';

class PostView extends GetView<AcademyController> {
  final int itemCount;
  final List lists;
  final String title;
  final VoidCallback? onTapSeeMore;

  const PostView({
    Key? key,
    required this.lists,
    required this.title,
    required this.onTapSeeMore,
    this.itemCount = 3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              title,
              style: GicTextStyle.h5.copyWith(color: GicColors.black1),
            ).width(191),
            const Spacer(),
            Text(
              'btnSeeMore'.tr,
              style: GicTextStyle.label.copyWith(color: GicColors.orange1),
            )
                .padding(horizontal: 8, vertical: 8)
                .ripple()
                .gestures(onTap: onTapSeeMore)
                .marginOnly(right: 16),
          ],
        ).padding(left: 16),
        Obx(
          () {
            if (controller.isShimmer.value) {
              return const ShimmerList().marginOnly(left: 16, top: 8);
            } else {
              if (lists.isEmpty) {
                return Center(
                  child: PageBlankView(
                    width: 200,
                    height: 200,
                    title: 'academy.history.noData'.tr,
                    imageSvg: Assets.panaIllustNoData,
                  ),
                ).marginOnly(top: 8);
              } else {
                return ListView.separated(
                  physics: const ClampingScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: itemCount,
                  separatorBuilder: (_, __) => const Divider(height: 8),
                  itemBuilder: (context, index) {
                    final currItem = lists[index];
                    return NewsWidget(
                      image: currItem.image.toString(),
                      title: currItem.title.toString(),
                      times:
                          '${Jiffy(currItem.publishedAt.toString()).yMMMd}   ${Jiffy(currItem.publishedAt.toString()).Hms}',
                      onTap: () {
                        Get.to(
                          () => DefaultWebview(
                            title: title,
                            url: currItem.link,
                          ),
                        );

                        // AcademyRoutes.goToWebAcademy(
                        //   title: title,
                        //   initialUrl: currItem.link,
                        // );
                      },
                    );
                  },
                );
              }
            }
          },
        ),
      ],
    );
  }
}
