import 'package:flutter/material.dart';

/// Wrapper for stateful functionality to provide onInit calls in stateless widget
class StatefulWrapper extends StatefulWidget {
  final VoidCallback? onInit;
  final VoidCallback? onDispose;

  final Widget child;

  const StatefulWrapper({
    Key? key,
    required this.child,
    this.onInit,
    this.onDispose,
  }) : super(key: key);

  @override
  State<StatefulWrapper> createState() => _StatefulWrapperState();
}

class _StatefulWrapperState extends State<StatefulWrapper> {
  @override
  void initState() {
    widget.onInit?.call();

    super.initState();
  }

  @override
  void dispose() {
    widget.onDispose?.call();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
