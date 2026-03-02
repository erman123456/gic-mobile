import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/faq_list_entity.dart';
import 'package:gic_mobile/shared/widget/card_expansion_tile.dart';

class DefaultFAQ extends StatelessWidget {
  final List<FaqListEntity> lists;

  const DefaultFAQ({
    Key? key,
    required this.lists,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'label.questions'.tr,
            textAlign: TextAlign.left,
            style: GicTextStyle.h5.copyWith(color: GicColors.black),
          ).marginOnly(top: 40, bottom: 19),
        ),
        ListView.builder(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: lists.length,
          itemBuilder: (context, index) {
            final currItem = lists[index];
            return CardExpansionTile(
              title: currItem.title,
              children: [
                Html(
                  data: currItem.body,
                  style: {
                    "html": Style(
                      color: GicColors.black2,
                      fontFamily: FontFamily.roboto,
                    ),
                  },
                ).marginOnly(bottom: 12, left: 16),
              ],
            ).marginOnly(bottom: 12);
          },
        ).marginOnly(bottom: 20),
      ],
    );
  }
}
