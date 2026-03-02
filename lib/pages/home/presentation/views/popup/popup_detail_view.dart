import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/home/domain/entity/popup_entity.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class PopUpDetailView extends StatelessWidget {
  final PopUpEntity data;

  const PopUpDetailView({
    Key? key,
    required this.data,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DefaultAppBar(
        title: 'Detail Promo',
      ),
      body: [
        AspectRatio(
          aspectRatio: 3 / 1,
          child: DefaultImageNetwork(
            imageUrl: data.image,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 21),
        Text(
          data.title,
          style: GicTextStyle.caption1,
        ).padding(horizontal: 16),
        const Divider(thickness: 2).padding(vertical: 10),
        DefaultHtmlWidget(htmlData: data.description).padding(horizontal: 16),
      ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
    );
  }
}
