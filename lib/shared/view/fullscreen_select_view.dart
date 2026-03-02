import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:styled_widget/styled_widget.dart';

typedef PatternMatchingFunction<T> = bool Function(T item, String pattern);
typedef ItemBuilderWithSelectionStatus<T> = Widget Function(
  T item,
  bool isSelected,
);

class FullScreenSelectView<T> extends StatelessWidget {
  final String title;
  final RxList<T> items;
  final T? selectedItem;

  /// The [onTap] gesture need to be handled from here
  /// It also need to call [Get.back()] so the page is closed after select
  final ItemBuilderWithSelectionStatus<T> itemBuilder;

  final bool withDivider;
  final String? emptyListTitle;
  final String? emptyListSubtitle;
  final String? emptyListSvgAsset;
  final String? emptyListBtnLabel;
  final VoidCallback? emptyListBtnOnTap;

  final TextEditingController? searchCtrl;
  final bool withSearch;

  /// [withSearch] need set true
  /// example:
  /// ```
  /// searchPatternMatching: (item, pattern) {
  //    return item.accountNumber.toString().contains(pattern);
  //  },
  /// ```
  final PatternMatchingFunction<T>? searchPatternMatching;

  final RxList<T>? filteredItem;

  static final defaultCheckIcon = SvgPicture.asset(
    Assets.check,
    colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
  );

  static showDefaultCheckIcon({required bool visible}) =>
      Visibility(visible: visible, child: defaultCheckIcon);

  FullScreenSelectView({
    Key? key,
    required this.title,
    required this.items,
    this.selectedItem,
    required this.itemBuilder,
    this.withDivider = true,
    this.emptyListTitle,
    this.emptyListSubtitle,
    this.emptyListSvgAsset,
    this.emptyListBtnLabel,
    this.emptyListBtnOnTap,
    this.withSearch = false,
    this.searchPatternMatching,
  })  : searchCtrl = withSearch ? TextEditingController() : null,
        filteredItem = withSearch ? RxList(items.toList()) : null,
        super(key: key) {
    if (withSearch) {
      searchCtrl?.addListener(() {
        filteredItem?.value = items
            .where(
              (item) =>
                  searchPatternMatching?.call(item, searchCtrl?.text ?? '') ??
                  true,
            )
            .toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: title),
      body: Obx(() {
        Widget listItems = buildList(items);
        if (withSearch && searchCtrl != null) {
          listItems = Column(
            children: [
              DefaultTextFormField(
                isRequired: false,
                controller: searchCtrl,
                labelText: 'Search...',
                autofocus: true,
              ).padding(horizontal: 16, vertical: 4),
              buildList(filteredItem ?? items).flexible(),
            ],
          );
        }

        return items.toList().isEmpty ? buildNoListPage() : listItems;
      }),
      bottomNavigationBar: Obx(
        () => items.isEmpty &&
                emptyListBtnLabel != null &&
                emptyListBtnOnTap != null
            ? DefaultSubmitButton(
                label: emptyListBtnLabel ?? '',
                onTap: emptyListBtnOnTap,
              )
            : const SizedBox(),
      ),
    );
  }

  Widget buildNoListPage() {
    return PageBlankView(
      title: emptyListTitle ?? 'No List',
      subTitle: emptyListSubtitle ?? '',
      imageSvg: emptyListSvgAsset ?? Assets.panaIllustEmpty,
    ).center();
  }

  Widget buildList(List<T> items) {
    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) => withDivider
          ? const Divider(height: 1, thickness: 2)
          : const SizedBox(),
      itemBuilder: (_, i) {
        final currItem = items[i];

        return itemBuilder(currItem, currItem == selectedItem);
      },
    );
  }
}
