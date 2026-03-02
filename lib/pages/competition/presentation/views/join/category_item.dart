import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_category_entity.dart';
import 'package:styled_widget/styled_widget.dart';

class CategoryItem extends StatelessWidget {
  final CompetitionCategoryEntity item;

  const CategoryItem({
    Key? key,
    required this.item,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutGrid(
      rowSizes: const [auto, auto],
      columnSizes: const [auto, auto],
      children: [
        GridPlacement(
          rowSpan: 2,
          child: Text(
            item.name,
            style: GicTextStyle.body1.copyWith(color: GicColors.black2),
          ).alignment(Alignment.centerLeft),
        ),
        Text(
          item.finalMinimumEquity,
          textAlign: TextAlign.end,
          style: GicTextStyle.body1.copyWith(color: GicColors.green),
        ).alignment(Alignment.centerRight),
        Text(
          item.description,
          textAlign: TextAlign.end,
          style: GicTextStyle.caption2.copyWith(color: GicColors.secondary),
        ).alignment(Alignment.centerRight),
      ],
    ).paddingSymmetric(horizontal: 8, vertical: 8).decorated(
          color: GicColors.black5.withOpacity(.5),
          borderRadius: BorderRadius.circular(4),
        );
  }
}
