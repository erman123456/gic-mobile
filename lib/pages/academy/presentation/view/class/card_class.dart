import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/academy/presentation/controller/academy_controller.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:shimmer/shimmer.dart';

class CardClass extends GetView<AcademyController> {
  const CardClass({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final lists = controller.classList;
    return Obx(
      () {
        if (controller.isShimmer.value) {
          return ListView.builder(
            physics: const ClampingScrollPhysics(),
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: 3,
            itemBuilder: (context, index) {
              return Shimmer.fromColors(
                baseColor: AppConfigs.shimmerBaseColor,
                highlightColor: AppConfigs.shimmerHighlightColor,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Container(
                    width: 150,
                    height: 60,
                    color: Colors.white,
                  ),
                ),
              ).marginOnly(top: 16, left: 16);
            },
          );
        } else {
          return ListView.builder(
            physics: const ClampingScrollPhysics(),
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: lists.length,
            itemBuilder: (context, index) {
              final currItem = lists[index];
              final id = currItem.id;
              final name = currItem.name;
              final image = currItem.image;
              // final extension = currItem.image.split('.').last;
              return InkWell(
                onTap: () => AcademyRoutes.goToDetailClass(
                  classId: id.toString(),
                  classTitle: name,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: SizedBox(
                    width: 150,
                    height: 100,
                    child: DefaultImageNetwork(
                      imageUrl: image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ).marginOnly(top: 16, left: 16),
              );
            },
          );
        }
      },
    );
  }
}
