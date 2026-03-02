import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/home/presentation/views/transaction_card.dart';
import 'package:gic_mobile/shared/widget/information_dialog.dart';
import 'package:styled_widget/styled_widget.dart';

class DialogFeatureList extends StatelessWidget {
  final List<FeatureLists> lists;

  const DialogFeatureList({
    Key? key,
    required this.lists,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InformationDialog(
      content: ListView.separated(
        shrinkWrap: true,
        itemCount: lists.length,
        separatorBuilder: (_, __) => const Divider(height: 2),
        itemBuilder: (_, i) {
          final curr = lists[i];
          final title = curr.title.toString();
          final subTitle = curr.subTitle.toString();
          final leading = curr.leading;
          final onTap = curr.onTap;
          return ListTile(
            onTap: () {
              if (Get.isDialogOpen ?? false) {
                Get.back();
              }

              onTap();
            },
            title: Text(
              title,
              style: GicTextStyle.h6Bold.copyWith(color: GicColors.black1),
            ),
            subtitle: Text(
              subTitle,
              style: GicTextStyle.h7.copyWith(color: GicColors.black1),
            ),
            leading: leading,
          );
        },
      ),
    ).width(double.infinity);
  }
}
