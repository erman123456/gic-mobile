import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';

import 'default_app_bar.dart';
import 'default_menu_item.dart';

class SearchableSelect<T> extends StatelessWidget {
  late final _SearchableListController ctrl;

  final String titleText;
  final String btnSelectText;
  final Tuple2<T, String>? activeItem;
  final List<Tuple2<T, String>> items;
  final Function(Tuple2<T, String>)? onResult;
  final bool withBtnSelect;

  /// Use value1 instead of value2 for item list
  final bool useIdForItemList;

  SearchableSelect({
    Key? key,
    required this.titleText,
    required this.activeItem,
    required this.items,
    required this.btnSelectText,
    this.onResult,
    this.useIdForItemList = false,
    this.withBtnSelect = true,
  })  : ctrl = Get.put(_SearchableListController<T>(items, activeItem)),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: titleText),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            decoration: InputDecoration(
              hintText: 'Search'.tr,
              border: InputBorder.none,
              hintStyle: GicTextStyle.body3.copyWith(color: GicColors.black4),
            ),
            onChanged: (value) {
              ctrl.filter(items, value);
            },
          ).paddingSymmetric(vertical: 8, horizontal: 16),
          const Divider(height: 1),
          Expanded(
            child: Obx(
              () => ListView.builder(
                itemCount: ctrl.filteredList.length,
                itemBuilder: (ctx, i) {
                  final item = ctrl.filteredList[i];

                  return DefaultMenuItem(
                    titleText: useIdForItemList ? item.value1 : item.value2,
                    trailingWidget: Obx(
                      () => Visibility(
                        visible: ctrl.selectedItem.value == item,
                        child: SvgPicture.asset(
                          Assets.check,
                        ),
                      ),
                    ),
                    onTap: () => withBtnSelect
                        ? ctrl.selectedItem.value = item
                        : Get.back(result: item),
                  );
                },
              ),
            ),
          ),
          Visibility(
            visible: withBtnSelect,
            child: Obx(
              () {
                final selected = ctrl.selectedItem.value;
                return DefaultSubmitButton(
                  label: btnSelectText,
                  onTap: selected != null
                      ? () {
                          // bisa ambil dari onResult atau dari pop
                          onResult?.call(selected as Tuple2<T, String>);
                          Get.back(result: selected);
                        }
                      : null,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchableListController<T> extends GetxController {
  late final RxList<Tuple2<T, String>> filteredList;
  late final Rxn<Tuple2<T, String>> selectedItem;

  _SearchableListController(
    List<Tuple2<T, String>> fullList,
    Tuple2<T, String>? activatedItem,
  ) {
    filteredList = fullList.obs;
    selectedItem = activatedItem != null ? Rxn(activatedItem) : Rxn();
    filteredList.value = fullList;
  }

  void filter(List<Tuple2<T, String>> fullList, String pattern) {
    filteredList.value = fullList
        .where((i) => i.value2.toLowerCase().contains(pattern.toLowerCase()))
        .toList();
  }
}
