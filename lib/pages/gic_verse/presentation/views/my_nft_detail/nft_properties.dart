import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/trait_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/my_nft_detail_controller.dart';
import 'package:styled_widget/styled_widget.dart';

class NftProperties extends GetView<MyNftDetailController> {
  final List<TraitEntity> attributes;

  const NftProperties({
    Key? key,
    required this.attributes,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Properties',
          style: GicTextStyle.body4.copyWith(color: GicColors.orange1),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: attributes
              .map(
                (e) => _propertiesItem(
                  title: e.traitType,
                  value: e.value,
                  isNewTrait: false,
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _propertiesItem({
    required String title,
    required String value,
    bool isNewTrait = true,
  }) {
    const newTraitColor = Color(0xFF455A64);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(title, style: GicTextStyle.label),
        const SizedBox(height: 8),
        Text(
          value,
          style: GicTextStyle.caption2.copyWith(color: GicColors.blue1),
        ),
        const SizedBox(height: 8),
        Visibility(
          visible: isNewTrait,
          child: Text(
            'New Trait',
            style: GicTextStyle.caption2.copyWith(color: newTraitColor),
          ),
        ),
      ],
    )
        .padding(horizontal: 16, vertical: 8)
        .decorated(
          color: GicColors.deepOrange,
          border: Border.all(color: GicColors.orange1),
          borderRadius: BorderRadius.circular(8),
        )
        .constrained(width: .3.sw);
  }
}
