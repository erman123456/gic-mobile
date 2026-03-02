import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/academy/presentation/controller/card_class_controller.dart';
import 'package:gic_mobile/pages/academy/presentation/view/detail/list_academy_class.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:jiffy/jiffy.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class DetailClassView extends GetView<CardClassController> {
  const DetailClassView({Key? key}) : super(key: key);

  static final emptyDataWidget = Center(
    child: PageBlankView(
      title: 'error.dataNotFound'.tr,
      subTitle: 'academy.activities.nothing.subTitle'.tr,
      imageSvg: Assets.panaIllustNoData,
    ),
  ).expanded();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: controller.classTitle.value),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    final title = controller.classTitle.value;
    final lists = controller.scheduleListHelper;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'academy.classWelcome'.tr,
          style: GicTextStyle.h6.copyWith(color: GicColors.black2),
        ).marginOnly(top: 16),
        Text(
          title,
          style: GicTextStyle.h4.copyWith(color: GicColors.black1),
        ).marginOnly(top: 4, bottom: 24),
        Row(
          children: [
            Text(
              '${'academy.studySchedule'.tr} $title',
              style: GicTextStyle.h6.copyWith(color: GicColors.black2),
            ),
            const Spacer(),
            Text(
              'academy.viewAll'.tr,
              style: GicTextStyle.h6.copyWith(color: GicColors.orange1),
            ).ripple().gestures(
                  onTap: () => AcademyRoutes.goToShowMoreClass(title: title),
                ),
          ],
        ).marginOnly(top: 4, bottom: 24),
        Obx(
          () {
            if (controller.isShimmer.value) {
              return ListView.builder(
                physics: const ClampingScrollPhysics(),
                shrinkWrap: true,
                itemCount: 3,
                itemBuilder: (context, index) {
                  return DefaultShimmer(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Container(
                        width: 150,
                        height: 15,
                        color: Colors.white,
                      ),
                    ),
                  ).marginOnly(top: 4);
                },
              );
            } else {
              if (lists.itemList.isEmpty) {
                return Center(
                  child: Text(
                    '${'academy.classNothing'.tr} ${'academy.studySchedule'.tr} $title',
                    style: GicTextStyle.label.copyWith(color: GicColors.black1),
                  ).marginOnly(top: 20, bottom: 20),
                );
              } else {
                return ListView.builder(
                  physics: const ClampingScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: lists.itemList.length,
                  itemBuilder: (context, index) {
                    final currItem = lists.itemList[index];
                    final id = currItem.id.toString();
                    return ListAcademyClass(
                      date:
                          '${Jiffy(currItem.startClass.toString()).yMMMd} ${Jiffy(currItem.startClass.toString()).Hms}',
                      title: currItem.title,
                      onTap: () => AcademyRoutes.goToRegisterView(
                        classId: controller.classId.value.toString(),
                        scheduleId: id,
                        classTitle: title,
                      ),
                    );
                  },
                );
              }
            }
          },
        ),
        Text(
          'academy.tradingMaterial'.tr,
          style: GicTextStyle.h6.copyWith(color: GicColors.black1),
        ).padding(bottom: 10),
        _gridView(),
      ],
    ).padding(horizontal: 16);
  }

  Widget _gridView() {
    final refreshHelper = controller.tradingMaterialListHelper;
    return SmartRefresher(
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
        return ListView.builder(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: refreshHelper.itemList.length,
          itemBuilder: (context, index) {
            final currItem = refreshHelper.itemList[index];
            return CardWidget(
              image: currItem.image,
              title: currItem.title,
              module: currItem.moduleName,
              onTap: () => AcademyRoutes.goToWebAcademy(
                title: 'academy.tradingMaterial'.tr,
                initialUrl: currItem.link,
              ),
            );
          },
        ).marginOnly(top: 8);
      }),
    ).expanded();
  }
}

class CardWidget extends StatelessWidget {
  final String image;
  final String title;
  final String module;
  final VoidCallback? onTap;

  const CardWidget({
    Key? key,
    required this.image,
    required this.title,
    required this.module,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: DefaultImageNetwork(
                imageUrl: image,
                width: 110,
                height: 80,
                fit: BoxFit.cover,
              ),
            ).marginOnly(right: 8),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    module,
                    style: GicTextStyle.h6.copyWith(color: GicColors.black),
                  ),
                  Text(
                    title,
                    style: GicTextStyle.h6.copyWith(color: GicColors.black1),
                  ),
                ],
              ),
            ),
          ],
        ).ripple().gestures(onTap: onTap),
        const Divider().marginOnly(top: 8),
      ],
    );
  }
}
