import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/profit_claim_item_entity.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:jiffy/jiffy.dart';
import 'package:styled_widget/styled_widget.dart';

class ClaimBonus extends StatelessWidget {
  final String title;

  final List<ItemEntity> yearList;
  final int selectedYear;
  final Function(int id) onChangeYear;

  final Function(int idYear, int idMonth) onClaim;

  final List<ProfitClaimItemEntity> profitList;

  const ClaimBonus({
    Key? key,
    required this.title,
    required this.yearList,
    required this.selectedYear,
    required this.onChangeYear,
    required this.profitList,
    required this.onClaim,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: GicTextStyle.body4),
            const Spacer(),
            yearDropdown(),
          ],
        ).padding(horizontal: 16),
        const SizedBox(height: 6),
        ListView.separated(
          scrollDirection: Axis.horizontal,
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shrinkWrap: true,
          itemCount: profitList.length,
          separatorBuilder: (_, __) => const SizedBox(width: 16),
          itemBuilder: (_, i) => itemReward(i),
        ).height(100),
      ],
    );
  }

  Widget itemReward(int i) {
    final item = profitList[i];
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(Jiffy([selectedYear, item.month, 1]).yMMM),
        const SizedBox(height: 4),
        const DefaultImageAsset(
          asset: Assets.wgictCoinImage,
          width: 21,
          height: 21,
        ),
        const SizedBox(height: 4),
        Text(
          '${item.reward} ${item.iso}',
          style: GicTextStyle.caption2.copyWith(color: GicColors.orange1),
          textAlign: TextAlign.center,
        ).flexible(),
        const SizedBox(height: 4),
        _btnClaim(
          isClaimed: item.status,
          onTapClaim:
              item.reward <= 0 ? null : () => onClaim(selectedYear, item.month),
        ),
      ],
    ).constrained(maxWidth: 64);
  }

  Widget _btnClaim({
    bool isClaimed = false,
    VoidCallback? onTapClaim,
  }) {
    if (isClaimed) {
      return Text(
        'Claimed',
        style: GicTextStyle.caption2.copyWith(color: GicColors.red),
      )
          .padding(horizontal: 4, vertical: 2)
          .decorated(
            borderRadius: BorderRadius.circular(2),
            border: Border.all(color: GicColors.red, width: .5),
          )
          .padding(horizontal: 2, vertical: 2)
          .decorated(
            borderRadius: BorderRadius.circular(2),
            border: Border.all(color: GicColors.red, width: 1),
          );
    }

    return Text(
      'Claim',
      style: GicTextStyle.caption2.copyWith(color: Colors.white),
    )
        .padding(horizontal: 12, vertical: 4)
        .ripple()
        .gestures(onTap: onTapClaim)
        .decorated(
          color: onTapClaim == null ? GicColors.black4 : GicColors.orange1,
          borderRadius: BorderRadius.circular(2),
          border: Border.all(
              color: onTapClaim == null ? GicColors.black4 : GicColors.red),
        );
  }

  Widget yearDropdown() {
    return Obx(
      () => DropdownButton<int>(
        value: selectedYear,
        icon: SvgPicture.asset(
          Assets.lIconlyArrowDown2,
          width: 16,
          height: 16,
        ).padding(left: 4),
        underline: const SizedBox(),
        isDense: true,
        items: yearList
            .map(
              (e) => DropdownMenuItem<int>(
                value: e.id,
                child: Text(e.name),
              ),
            )
            .toList(),
        onChanged: (val) {
          if (val != null) {
            onChangeYear(val);
          }
        },
      ).padding(horizontal: 16, vertical: 2).decorated(
            border: Border.all(color: GicColors.orange1),
            borderRadius: BorderRadius.circular(4),
          ),
    );
  }
}
