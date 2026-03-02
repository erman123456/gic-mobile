import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class DialogConfirmation extends StatelessWidget {
  final String titleText;
  final String? subtitleText;
  final Widget? subtitleWidget;
  final VoidCallback? onTapAccept;

  const DialogConfirmation({
    Key? key,
    required this.titleText,
    this.subtitleText,
    this.subtitleWidget,
    this.onTapAccept,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Get.back(),
          visualDensity: VisualDensity.compact,
        ).positioned(right: 0, top: 0),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              titleText,
              textAlign: TextAlign.center,
              style: GicTextStyle.h6Bold,
            ).padding(horizontal: 42),
            const SizedBox(height: 16),
            subtitleWidget ??
                Text(
                  subtitleText ?? '',
                  textAlign: TextAlign.center,
                  style: GicTextStyle.body5.copyWith(color: GicColors.black2),
                ),
            const SizedBox(height: 24),
            Row(
              children: [
                _acceptButton(onTap: onTapAccept).expanded(),
                const SizedBox(width: 8),
                _declineButton().expanded(),
              ],
            )
          ],
        ).padding(horizontal: 16, vertical: 8),
      ],
    )
        .card()
        .constrained(minHeight: 160, maxHeight: 400, width: double.infinity)
        .padding(horizontal: 32, vertical: 32)
        .center();
  }

  Widget _declineButton() {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        foregroundColor: GicColors.black,
        backgroundColor: GicColors.orange1,
      ),
      onPressed: () => Get.back(),
      child: Text(
        'label.no'.tr,
        style: GicTextStyle.h6.copyWith(color: Colors.white),
      ),
    );
  }

  Widget _acceptButton({VoidCallback? onTap}) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: GicColors.orange1,
        side: const BorderSide(color: GicColors.orange1),
      ).copyWith(
        textStyle: MaterialStateProperty.resolveWith<TextStyle>(
          (states) {
            if (states.contains(MaterialState.disabled)) {
              return GicTextStyle.h6.copyWith(color: GicColors.black2);
            }
            return GicTextStyle.h6.copyWith(color: GicColors.orange1);
          },
        ),
        side: MaterialStateProperty.resolveWith<BorderSide>(
          (states) {
            if (states.contains(MaterialState.disabled)) {
              return const BorderSide(color: GicColors.black2);
            }
            return const BorderSide(color: GicColors.orange1);
          },
        ),
      ),
      child: Text('label.yes'.tr),
    );
  }
}
