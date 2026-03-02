import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/academy/presentation/controller/academy_post_controller.dart';
import 'package:gic_mobile/pages/academy/presentation/view/post/post_list.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:jiffy/jiffy.dart';

class ShowMoreWidget extends GetView<AcademyPostController> {
  final String image;
  final String titlePage;
  final String title;
  final String times;

  const ShowMoreWidget({
    Key? key,
    required this.image,
    required this.titlePage,
    required this.title,
    required this.times,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: DefaultImageNetwork(
            imageUrl: image,
            fit: BoxFit.cover,
          ),
        ),
        Text(
          title,
          style: GicTextStyle.h5.copyWith(color: GicColors.black1),
        ).marginOnly(left: 16, right: 16, top: 12),
        Text(
          '${Jiffy(times).yMMMd}   ${Jiffy(times).Hms}',
          style: GicTextStyle.h6.copyWith(color: GicColors.black2),
        ).marginOnly(left: 16, right: 16, top: 8),
        const Divider(
          thickness: 2,
        ),
        PostList(refreshHelper: controller.postListHelper),
      ],
    );
  }
}
