import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/academy/presentation/controller/class_register_controller.dart';
import 'package:gic_mobile/pages/academy/presentation/view/register/register_item.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';

class RegisterView extends GetView<ClassRegisterController> {
  const RegisterView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: controller.classTitle.value),
      body: Obx(
        () {
          final detailData = controller.scheduleDetail.value;
          if (detailData == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return RegisterItem(
            image: detailData.image,
            title: detailData.title,
            level: detailData.academyClassName,
            date: detailData.date,
            venue: detailData.venue,
            time: detailData.time,
            description: detailData.description,
            academyScheduleClassSpeaker: detailData.academyScheduleClassSpeaker,
            onTap: () {},
          );
        },
      ),
      bottomNavigationBar: Obx(
        () {
          final detailData = controller.scheduleDetail.value;
          if (detailData == null) {
            return DefaultSubmitButton(
              label: 'auth.signUp'.tr,
            );
          }
          return DefaultSubmitButton(
            label: 'auth.signUp'.tr,
            isLoading: controller.isLoading.value,
            onTap: detailData.isRegistered
                ? null
                : () => controller.sendRegisterSchedule(detailData.id.toString()),
          );
        },
      ),
    );
  }
}
