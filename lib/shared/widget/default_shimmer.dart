import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/app_configs.dart';
import 'package:shimmer/shimmer.dart';

class DefaultShimmer extends StatelessWidget {
  final double? width;
  final double? height;
  final Widget? child;

  const DefaultShimmer({
    Key? key,
    this.width,
    this.height,
    this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final defaultChild = ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: width,
        height: height,
        color: Colors.white,
      ),
    );

    return Shimmer.fromColors(
      baseColor: AppConfigs.shimmerBaseColor,
      highlightColor: AppConfigs.shimmerHighlightColor,
      child: child ?? defaultChild,
    );
  }
}
