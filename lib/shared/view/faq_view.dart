import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/faq_list_entity.dart';
import 'package:gic_mobile/shared/widget/card_expansion_tile.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:styled_widget/styled_widget.dart';

class FaqView extends StatelessWidget {
  final String title;
  final List<FaqListEntity> faqLists;

  const FaqView({
    Key? key,
    required this.title,
    required this.faqLists,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: title),
      body: _buildBody().scrollable(),
    );
  }

  Widget _buildBody() {
    if (faqLists.isEmpty) {
      return const CircularProgressIndicator();
    }

    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'label.questions'.tr,
            textAlign: TextAlign.left,
            style: GicTextStyle.h5.copyWith(color: GicColors.black),
          ).marginOnly(top: 20, bottom: 19),
        ),
        ListView.builder(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: faqLists.length,
          itemBuilder: (context, index) {
            final currItem = faqLists[index];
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
                ).padding(horizontal: 18, bottom: 12),
              ],
            ).marginOnly(bottom: 12);
          },
        ).marginOnly(bottom: 20),
      ],
    ).marginOnly(left: 16, right: 16);
  }
}
