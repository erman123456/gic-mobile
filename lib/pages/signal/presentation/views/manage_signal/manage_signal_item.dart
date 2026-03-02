import 'package:flutter/material.dart' hide VerticalDivider;
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_entity.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/sell_buy_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class ManageMasterItem extends StatelessWidget {
  final bool isEdit;
  final VoidCallback? onTapEdit;
  final smallLabel = GicTextStyle.label.copyWith(
    fontSize: 8,
    color: GicColors.black3,
  );

  final PostEntityItem item;

  ManageMasterItem(
    this.item, {
    Key? key,
    this.onTapEdit,
    this.isEdit = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return [
      [
        Flexible(
          child: Text(
            item.signalTitle,
            style: GicTextStyle.h6,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.start,
          ),
        ),
        const SizedBox(height: 6),
        [
          SellBuyWidget(id: item.signalType.id, name: item.signalType.name),
          const SizedBox(width: 8),
          Text(
            item.signalPair.name,
            style: GicTextStyle.body5.copyWith(
              color: GicColors.blue2,
              fontWeight: FontWeight.bold,
            ),
          ).padding(right: 20),
          Visibility(
            visible: isEdit,
            child: Text(
              item.createdAt.toJiffy().yMMMdjm,
              style: GicTextStyle.body5.copyWith(
                color: GicColors.black2,
              ),
            ),
          ),
        ].toRow(),
      ].toColumn(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
      ),
      const Spacer(),
      Visibility(
        visible: isEdit,
        child: [
          SvgPicture.asset(
            Assets.bIconlyEdit,
            width: 20,
            height: 20,
            colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
          ).padding(right: 3),
          Text(
            'btnEdit'.tr,
            style: GicTextStyle.caption1.copyWith(color: GicColors.orange1),
          ),
        ].toRow().gestures(onTap: onTapEdit),
      ),
      Visibility(
        visible: !isEdit,
        child: Text(
          item.createdAt.toJiffy().yMMMdjm,
          style: GicTextStyle.body5.copyWith(
            color: GicColors.black2,
          ),
        ),
      ),
    ].toRow().padding(horizontal: Dimens.horizontalPadding, vertical: 4);
  }
}
