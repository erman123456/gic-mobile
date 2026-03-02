import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/webinar/domain/entity/webinar_detail_entity.dart';
import 'package:gic_mobile/pages/webinar/presentation/controllers/webinar_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:jiffy/jiffy.dart';
import 'package:styled_widget/styled_widget.dart';

class WebinarDetailView extends GetView<WebinarController> {
  const WebinarDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'Webinar'.tr),
      body: Obx(() {
        final detail = controller.webinarDetail.value;
        if (detail == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return _buildBody(detail);
      }),
      bottomNavigationBar: Obx(() {
        final detail = controller.webinarDetail.value;
        final isRegistered = (detail?.isRegistered ?? false);
        final canRegistered =
            !isRegistered && !(detail?.isExpired ?? true) && (detail != null);

        return DefaultSubmitButton(
          label:
              isRegistered ? 'webinar.alreadyRegistered'.tr : 'btnRegister'.tr,
          onTap: canRegistered
              ? () => controller.toRegisterPage(
                    webinarId: controller.webinarId.value,
                  )
              : null,
        );
      }),
    );
  }

  Widget _buildBody(WebinarDetailEntity detail) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DefaultImageNetwork(
            imageUrl: detail.image,
            fit: BoxFit.cover,
            width: double.infinity,
          ),
          Text(
            detail.title,
            style: GicTextStyle.h4.copyWith(color: GicColors.black1),
          ).marginOnly(top: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'academy.date'.tr,
                      style: GicTextStyle.h6.copyWith(color: GicColors.black1),
                    ),
                    const SizedBox(height: 4),
                    ...(detail.webinarDates
                        .map(
                          (e) => Text(
                            Jiffy(e.startDate).yMMMEd,
                            style: GicTextStyle.h6
                                .copyWith(color: GicColors.orange1),
                          ),
                        )
                        .toList())
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'academy.time'.tr,
                      style: GicTextStyle.h6.copyWith(color: GicColors.black1),
                    ),
                    const SizedBox(height: 4),
                    ...(detail.webinarDates
                        .map((e) => _timeItem(DateTimeRange(
                              start: e.startDate,
                              end: e.endDate,
                            )))
                        .toList()),
                  ],
                ),
              ),
            ],
          ).marginOnly(top: 13),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Venue',
                style: GicTextStyle.h6.copyWith(color: GicColors.black1),
              ).marginOnly(top: 16),
              Text(
                detail.venue,
                style: GicTextStyle.h6.copyWith(color: GicColors.orange1),
              ).marginOnly(top: 4),
            ],
          ),
          Text(
            'Speakers',
            style: GicTextStyle.h6.copyWith(color: GicColors.black1),
          ).marginOnly(top: 16),
          ListView.builder(
            physics: const ClampingScrollPhysics(),
            shrinkWrap: true,
            itemCount: detail.webinarSpeakers.length,
            itemBuilder: (context, index) {
              final currItem = detail.webinarSpeakers[index];
              final position = currItem.position.toString();
              return RichText(
                textAlign: TextAlign.left,
                text: TextSpan(
                  text: currItem.name.toString(),
                  style:
                      GicTextStyle.caption1.copyWith(color: GicColors.orange1),
                  recognizer: TapGestureRecognizer()..onTap = () {},
                  children: [
                    TextSpan(
                      text: ', $position',
                      style: GicTextStyle.caption1
                          .copyWith(color: GicColors.black2),
                    ),
                  ],
                ),
              ).marginOnly(top: 4);
            },
          ),
          Text(
            'academy.description'.tr,
            style: GicTextStyle.h6.copyWith(color: GicColors.black1),
          ).marginOnly(top: 16),
          Html(
            data: detail.description,
            style: {
              "html": Style(
                color: GicColors.black2,
                fontFamily: FontFamily.roboto,
                fontSize: FontSize(GicTextStyle.caption1.fontSize ?? 14.sp),
              ),
              "body": Style(
                margin: Margins.zero,
              )
            },
          ).marginOnly(top: 4),
        ],
      ).marginAll(16),
    );
  }

  Widget _timeItem(DateTimeRange range) {
    return RichText(
      text: TextSpan(
        style: GicTextStyle.h6.copyWith(color: GicColors.orange1),
        children: [
          TextSpan(text: Jiffy(range.start).Hm),
          const TextSpan(text: ' - '),
          TextSpan(text: Jiffy(range.end).Hm),
        ],
      ),
    );
  }
}
