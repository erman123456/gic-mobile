import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:styled_widget/styled_widget.dart';

class InformationDialog extends StatelessWidget {
  final Widget content;
  final bool showTopIndicator;

  const InformationDialog({
    Key? key,
    required this.content,
    this.showTopIndicator = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Visibility(
                visible: showTopIndicator, child: _buildSwipeIndicator()),
            content.padding(vertical: 12),
          ],
        ).padding(all: 8),
      ),
    );
  }

  Widget _buildSwipeIndicator() {
    return const SizedBox(width: 64, height: 2)
        .decorated(
            color: GicColors.black4, borderRadius: BorderRadius.circular(2))
        .alignment(Alignment.topCenter)
        .padding(bottom: 16);
  }
}
