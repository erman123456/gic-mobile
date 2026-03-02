import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:styled_widget/styled_widget.dart';

class ShowDialog extends StatelessWidget {
  final String labelTitle;
  final String label1;
  final String label2;
  final String label3;
  final Color textColor1;
  final Color textColor2;
  final Color textColor3;
  final double? width;
  final double? height;
  final VoidCallback? onTap;

  const ShowDialog({
    Key? key,
    this.labelTitle = '',
    this.label1 = '',
    this.label2 = '',
    this.label3 = '',
    this.textColor1 = GicColors.black,
    this.textColor2 = GicColors.black,
    this.textColor3 = GicColors.black,
    required this.width,
    required this.height,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: SizedBox(
          width: 350,
          height: height,
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Get.back(),
                  child: const Icon(
                    Icons.close,
                    color: Colors.black,
                  ),
                ),
              ),
              Visibility(
                visible: labelTitle.isNotEmpty ? true : false,
                child: Text(
                  labelTitle,
                  textAlign: TextAlign.center,
                  style: GicTextStyle.h6Bold.copyWith(color: textColor1),
                ).padding(left: 16, right: 16, bottom: 10),
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                width: 290,
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: label1,
                    style: GicTextStyle.h6.copyWith(color: textColor1),
                    children: [
                      TextSpan(
                        text: ' $label2 ',
                        style: GicTextStyle.h6.copyWith(color: textColor2),
                      ),
                      TextSpan(
                        text: label3,
                        style: GicTextStyle.h6.copyWith(color: textColor3),
                      ),
                    ],
                  ),
                ),
              ),
              Center(
                child: Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(left: 30, right: 10),
                      child: ElevatedButton(
                        onPressed: onTap,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          side: const BorderSide(color: GicColors.orange1),
                          fixedSize: const Size(140, 0),
                        ),
                        child: Text(
                          'label.yes'.tr,
                          style: GicTextStyle.h6
                              .copyWith(color: GicColors.orange1),
                        ),
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        fixedSize: const Size(140, 0),
                      ),
                      onPressed: () => Get.back(),
                      child: Text(
                        'label.no'.tr,
                        style: GicTextStyle.h6.copyWith(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
