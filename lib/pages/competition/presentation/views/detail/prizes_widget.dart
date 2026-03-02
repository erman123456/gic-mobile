import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_prize_entity.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/card_expansion_tile.dart';
import 'package:styled_widget/styled_widget.dart';

import 'prizes_item.dart';

class PrizesWidget extends StatelessWidget {
  final List<CompetitionPrizeEntity> dataValue;

  const PrizesWidget({required this.dataValue, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CardExpansionTile(
      isDefaultExpanded: true,
      title: 'competition.prizeWinner'.tr,
      children: [
        ListView.builder(
          itemCount: dataValue.length,
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            final currItem = dataValue[index];
            final image = currItem.image;
            final body = currItem.name;
            final value = currItem.value;
            final description = currItem.description;
            return PrizesItem(
              image: image,
              body: body,
              amount: value.toPriceFormat(noDecimal: true),
              description: description,
              isOpen: description.isNotEmpty,
            ).padding(horizontal: 10, vertical: 5);
          },
        ),
      ],
    );
  }
}
