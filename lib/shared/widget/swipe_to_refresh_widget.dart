import 'package:flutter/material.dart';

class SwipeToRefreshWidget extends StatelessWidget {
  final RefreshCallback onRefresh;
  final Widget child;
  final bool shrinkWrap;

  const SwipeToRefreshWidget({
    Key? key,
    required this.onRefresh,
    required this.child,
    this.shrinkWrap = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: CustomScrollView(
        shrinkWrap: shrinkWrap,
        slivers: [
          SliverFillRemaining(child: child),
        ],
      ),
    );
  }
}
