import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/app_configs.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerList extends StatelessWidget {
  final int count;
  const ShimmerList({
    Key? key,
    this.count = 3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const ClampingScrollPhysics(),
      shrinkWrap: true,
      itemCount: count,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: AppConfigs.shimmerBaseColor,
          highlightColor: AppConfigs.shimmerHighlightColor,
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Container(
                  width: 150,
                  height: 80,
                  color: Colors.white,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Container(
                      width: 100,
                      height: 15,
                      color: Colors.white,
                    ),
                  ).marginOnly(bottom: 4),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Container(
                      width: 150,
                      height: 15,
                      color: Colors.white,
                    ),
                  ),
                ],
              ).marginOnly(left: 4)
            ],
          ).marginOnly(top: 4),
        );
      },
    );
  }
}
