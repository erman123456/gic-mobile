import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:styled_widget/styled_widget.dart';

import 'searchable_select.dart';

class FullScreenSelectNext<T> extends StatelessWidget {
  final String titleText;
  final String btnSelectText;
  final Tuple2<T, String>? currentItem;
  final List<Tuple2<T, String>> items;
  final Function(Tuple2<T, String>) onChanged;
  final bool isRequired;
  final bool isSearchable;
  final bool isReadOnly;
  final bool isBtn;
  final bool isBtnNext;
  final VoidCallback? onTapBtn;

  FullScreenSelectNext({
    Key? key,
    required this.titleText,
    required this.currentItem,
    required this.items,
    required this.onChanged,
    this.isRequired = true,
    this.isSearchable = false,
    this.isReadOnly = false,
    this.isBtn = false,
    this.isBtnNext = false,
    this.onTapBtn,
    this.btnSelectText = '',
  })  : assert(isSearchable ? btnSelectText.isNotEmpty : !isSearchable,
            'Please Add btnSelectText if you use searchable list'),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    final itemLabel =
        currentItem == null ? 'btnSelect'.tr : currentItem!.value2;
    if (isBtn) {
      return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: GicColors.orange1,
        ),
        onPressed: isReadOnly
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
        child: Text(
          titleText,
          style: GicTextStyle.h5.copyWith(color: Colors.white),
        ),
      );
    } else if (isBtnNext) {
      return isSearchable
          ? _buildSearchableSelectScreen()
          : _buildSelectScreen();
    } else {
      return DefaultMenuItem(
        titleWidget: RichText(
          text: TextSpan(
            style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
            children: [
              TextSpan(text: titleText),
              TextSpan(
                text: isRequired ? ' *' : '',
                style: const TextStyle(color: GicColors.red),
              )
            ],
          ),
        ),
        trailingText: itemLabel,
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
  }

  Widget _buildSelectScreen() {
    final listItemWidget = items
        .map(
          (item) => DefaultMenuItem(
            titleText: item.value2,
            trailingWidget: Visibility(
              visible: currentItem == item,
              child: SvgPicture.asset(
                Assets.check,
              ),
            ),
            onTap: isBtn ? onTapBtn : () => Get.back(result: item),
          ),
        )
        .toList();

    return Scaffold(
      appBar: DefaultAppBar(title: titleText),
      body: ListView(children: listItemWidget),
    );
  }

  Widget _buildSearchableSelectScreen() {
    return SearchableSelect<T>(
      titleText: titleText,
      btnSelectText: btnSelectText,
      activeItem: currentItem,
      items: items,
    );
  }
}
