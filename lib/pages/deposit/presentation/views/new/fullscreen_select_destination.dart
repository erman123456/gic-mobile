import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/fund_transfer/domain/entity/fund_transfer_account_entity.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:styled_widget/styled_widget.dart';

class FullScreenSelectDestination<T> extends StatelessWidget {
  final String titleText;
  final String btnSelectText;
  final FundTransferAccountEntity currentItem;
  final List<FundTransferAccountEntity> items;
  final Function(FundTransferAccountEntity) onChanged;
  final bool isRequired;
  final bool isTrailingTextColor;

  FullScreenSelectDestination({
    Key? key,
    required this.titleText,
    required this.currentItem,
    required this.items,
    required this.onChanged,
    this.isRequired = true,
    this.isTrailingTextColor = false,
    this.btnSelectText = '',
  })  : assert(btnSelectText.isNotEmpty,
            'Please Add btnSelectText if you use searchable list'),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    final itemLabel =
        currentItem.name.isEmpty ? 'btnSelect'.tr : currentItem.name;

    return DefaultMenuItem(
      titleWidget: RichText(
        text: TextSpan(
          style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
          children: [
            TextSpan(text: titleText, style: GicTextStyle.body2),
            TextSpan(
              text: isRequired ? ' *' : '',
              style: const TextStyle(color: GicColors.red),
            )
          ],
        ),
      ),
      trailingText: itemLabel,
      trailingTextColor: isTrailingTextColor ? GicColors.orange1 : null,
    ).border(bottom: .5, color: const Color(0xFFE8E8E8)).ripple().gestures(
      onTap: () async {
        final FundTransferAccountEntity? res = await Get.to(() => _buildSelectScreen());
        if (res != null) {
          onChanged(res);
        }
      },
    );
  }

  Widget _buildSelectScreen() {
    final listItemWidget = items.map(
      (item) {
        // compare by value, not hash
        final isSelected =
            currentItem.value.isEmpty ? false : currentItem.value == item.value;
        return DefaultMenuItem(
          titleText: item.name,
          trailingWidget: Visibility(
            visible: isSelected,
            child: SvgPicture.asset(
              Assets.check,
            ),
          ),
          onTap: () => Get.back(result: item),
        );
      },
    ).toList();

    return Scaffold(
      appBar: DefaultAppBar(title: titleText),
      body: (listItemWidget.isEmpty)
          ? Center(
              child: PageBlankView(
                title: 'gicTrade.nothing.title'.tr,
                subTitle: 'label.subTitleNoAccount'.tr,
                imageSvg: Assets.panaIllustTreasure,
              ),
            )
          : ListView(children: listItemWidget),
    );
  }
}
