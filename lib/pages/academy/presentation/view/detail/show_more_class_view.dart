import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/academy/presentation/controller/card_class_controller.dart';
import 'package:gic_mobile/pages/academy/presentation/view/detail/list_academy_class.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:jiffy/jiffy.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class ShowMoreClassView extends GetView<CardClassController> {
  const ShowMoreClassView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final title = controller.classTitle.value;
    return Scaffold(
      appBar: DefaultAppBar(
        title: '${'academy.studySchedule'.tr} $title',
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    final refreshHelper = controller.scheduleListHelper;
    final title = controller.classTitle.value;
    return SmartRefresher(
      key: refreshHelper.globalKey,
      controller: refreshHelper.refreshCtrl,
      enablePullDown: true,
      enablePullUp: true,
      onLoading: () => refreshHelper.loadMore(),
      onRefresh: () => refreshHelper.refresh(),
      child: Obx(
        () {
          if (refreshHelper.isListEmpty) {
            return Center(
              child: PageBlankView(
                title: 'error.dataNotFound'.tr,
                subTitle: '${'academy.classNothing'.tr} ${'academy.studySchedule'.tr}',
                imageSvg: Assets.panaIllustNoData,
              ),
            );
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
              final id = currItem.id.toString();
              return ListAcademyClass(
                date:
                    '${Jiffy(currItem.startClass.toString()).yMMMd} ${Jiffy(currItem.startClass.toString()).Hms}',
                title: currItem.title,
                onTap: () => AcademyRoutes.goToRegisterView(
                  classId: controller.classId.toString(),
                  scheduleId: id,
                  classTitle: title,
                ),
              );
            },
          ).marginAll(16);
        },
      ),
    );
  }
}
