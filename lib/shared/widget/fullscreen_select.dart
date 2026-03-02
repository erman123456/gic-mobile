import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:styled_widget/styled_widget.dart';

import 'default_menu_item.dart';
import 'searchable_select.dart';

class FullScreenSelect<T> extends StatelessWidget {
  final String titleText;
  final TextStyle? titleTextStyle;
  final String btnSelectText;
  final Tuple2<T, String>? currentItem;
  final List<Tuple2<T, String>> items;
  final Function(Tuple2<T, String>) onChanged;
  final bool isRequired;
  final bool isSearchable;
  final bool isReadOnly;
  final bool showAsterisk;
  final bool isTrailingTextColor;
  final String? emptyListTitle;
  final String? emptyListSubtitle;
  final String? emptyListSvgAsset;
  final EdgeInsetsGeometry? contentPadding;
  final bool withBtnSelect;

  FullScreenSelect({
    Key? key,
    required this.titleText,
    required this.currentItem,
    required this.items,
    required this.onChanged,
    this.titleTextStyle,
    this.isRequired = true,
    this.isSearchable = false,
    this.isReadOnly = false,
    this.showAsterisk = true,
    this.isTrailingTextColor = false,
    this.btnSelectText = '',
    this.emptyListTitle,
    this.emptyListSubtitle,
    this.emptyListSvgAsset,
    this.contentPadding,
    this.withBtnSelect = true,
  })  : assert(isSearchable ? btnSelectText.isNotEmpty : !isSearchable,
            'Please Add btnSelectText if you use searchable list'),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    final itemLabel =
        currentItem == null ? 'btnSelect'.tr : currentItem!.value2;

    return DefaultMenuItem(
      contentPadding: contentPadding,
      titleWidget: RichText(
        text: TextSpan(
          style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
          children: [
            TextSpan(
                text: titleText, style: titleTextStyle ?? GicTextStyle.caption1),
            TextSpan(
              text: isRequired && showAsterisk ? ' *' : '',
              style: const TextStyle(color: GicColors.red),
            )
          ],
        ),
      ),
      trailingText: itemLabel,
      trailingTextColor: isTrailingTextColor ? GicColors.orange1 : null,
    ).border(bottom: .5, color: const Color(0xFFE8E8E8)).ripple().gestures(
          onTap: isReadOnly
              ? null
              : () async {
                  final Tuple2<T, String>? res = await Get.to(() {
                    return isSearchable
                        ? _buildSearchableSelectScreen()
                        : _buildSelectScreen();
                  });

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
            currentItem == null ? false : currentItem!.value1 == item.value1;
        return DefaultMenuItem(
          titleText: item.value2,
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
                title: emptyListTitle ?? 'gicTrade.nothing.title'.tr,
                subTitle: emptyListSubtitle ?? 'label.subTitleNoAccount'.tr,
                imageSvg: emptyListSvgAsset ?? Assets.panaIllustTreasure,
              ),
            )
          : ListView(children: listItemWidget),
    );
  }

  Widget _buildSearchableSelectScreen() {
    return SearchableSelect<T>(
      titleText: titleText,
      btnSelectText: btnSelectText,
      activeItem: currentItem,
      items: items,
      withBtnSelect: withBtnSelect,
    );
  }
}
