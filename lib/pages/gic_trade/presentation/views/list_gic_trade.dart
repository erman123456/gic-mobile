import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/show_dialog.dart';

class ListGicTrade extends StatelessWidget {
  final int id;
  final String iconPath;
  final String accountType;
  final String status;
  final VoidCallback? onTap;

  const ListGicTrade({
    Key? key,
    required this.id,
    required this.iconPath,
    required this.accountType,
    required this.onTap,
    this.status = '',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        ListTile(
          leading: DefaultImageNetwork(
            imageUrl: iconPath,
            width: 60,
            height: 60,
          ),
          title: RichText(
            text: TextSpan(
              text: '$accountType - ',
              style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
              children: [
                TextSpan(
                  text: '$id',
                  style:
                      GicTextStyle.caption1.copyWith(color: GicColors.black2),
                ),
              ],
            ),
          ),
          // trailing: manage(),
          onTap: onTap,
        ),
        const Divider()
      ],
    );
  }

  // Widget manage() {
  //   return Obx(
  //     () {
  //       if (controller.manageAccount.value == true) {
  //         return InkWell(
  //           onTap: () => Get.dialog(showDialog()),
  //           child: Text(
  //             'btnDelete'.tr,
  //             style: GicTextStyle.label.copyWith(color: Colors.red),
  //           ),
  //         );
  //       } else {
  //         return InkWell(
  //           onTap:
  //               status == 'Berhenti' ? () => Get.dialog(showDialog()) : onTap,
  //           child: Text(
  //             status,
  //             style: GicTextStyle.label.copyWith(
  //                 color: status == 'Berhenti' ? Colors.red : GicColors.orange1),
  //           ),
  //         );
  //       }
  //     },
  //   );
  // }

  Widget showDialog() {
    return ShowDialog(
      label1: 'gicTrade.deleteLabel1'.tr,
      textColor1: GicColors.black1,
      label2: accountType,
      textColor2: GicColors.orange1,
      label3: 'gicTrade.deleteLabel2'.tr,
      textColor3: GicColors.black1,
      width: 310,
      height: 190,
      onTap: () => Get.back(),
    );
  }
}
