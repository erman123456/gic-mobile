import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

enum NotifOptionAction { markAsRead, delete }

class NotifOptionEntry extends PopupMenuEntry<NotifOptionAction> {
  const NotifOptionEntry({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => NotifOptionState();

  @override
  double get height => 0;

  @override
  bool represents(NotifOptionAction? value) =>
      value == NotifOptionAction.markAsRead ||
      value == NotifOptionAction.delete;
}

class NotifOptionState extends State<NotifOptionEntry> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildButton(
            label: 'notification.markAsRead'.tr,
            onTap: () => back(NotifOptionAction.markAsRead)),
        const Divider(height: 6),
        _buildButton(
          label: 'btnDelete'.tr,
          onTap: () => back(NotifOptionAction.delete),
        ),
      ],
    ).width(300);
  }

  Widget _buildButton({
    required String label,
    required VoidCallback onTap,
  }) {
    final textStyle =
        GicTextStyle.body1.copyWith(color: const Color(0xFF757575));

    return Text(label)
        .textAlignment(TextAlign.center)
        .textStyle(textStyle)
        .padding(vertical: 8)
        .ripple()
        .gestures(onTap: onTap);
  }

  void back(NotifOptionAction action) => Get.back(result: action);
}
