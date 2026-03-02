import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/academy/presentation/controller/academy_post_controller.dart';
import 'package:gic_mobile/pages/academy/presentation/view/post/show_more_widget.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';

class ShowMorePostView extends GetView<AcademyPostController> {
  const ShowMorePostView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final title = controller.title.value;
    return Scaffold(
      appBar: DefaultAppBar(
        title: title,
      ),
      body: Obx(() {
        final lists = controller.postList;
        if (lists.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return ShowMoreWidget(
          titlePage: title,
          image: lists[0].image.toString(),
          title: lists[0].title.toString(),
          times: lists[0].publishedAt.toString(),
        );
      }),
    );
  }
}
