import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/wallet_history_entity.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:styled_widget/styled_widget.dart';

class DetailWalletTransaction extends StatelessWidget {
  final WalletHistoryEntity item;

  static const double itemSpacing = 6;

  const DetailWalletTransaction({
    Key? key,
    required this.item,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'wallet.transactions'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    final int status = item.status;

    String iconPath;
    Color colors;

    if (status == 1) {
      iconPath = Assets.walletTransactionPending;
      colors = GicColors.orange2;
    } else if (status == 2) {
      iconPath = Assets.walletTransactionSuccess;
      colors = GicColors.green;
    } else {
      iconPath = Assets.walletTransactionFailed;
      colors = GicColors.red;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DefaultImageAsset(asset: iconPath).center(),
        Text(item.action, style: GicTextStyle.h5).center(),
        const Divider().padding(top: 19, bottom: 3),
        __detail('label.date'.tr, item.dateTime.toDefaultFormat()),
        const SizedBox(height: itemSpacing),
        __detail('academy.time'.tr, item.dateTime.toFormat('Hms')),
        const SizedBox(height: itemSpacing),
        __detail('wallet.total'.tr, item.amount),
        const SizedBox(height: itemSpacing),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Status',
              style: GicTextStyle.label.copyWith(color: GicColors.black2),
            ).flexible(),
            Text(
              item.statusValue,
              textAlign: TextAlign.right,
              style: GicTextStyle.h6.copyWith(color: colors),
            ).flexible(),
          ],
        ),
        const SizedBox(height: itemSpacing + 8),
        Text(
          'Detail'.tr,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ),
        const SizedBox(height: itemSpacing),
        DefaultHtmlWidget(
          htmlData: item.description,
          isSelectable: true,
          // style: GicTextStyle.h6.copyWith(color: GicColors.black2),
        ).expanded(),
      ],
    ).padding(all: 16);
  }

  Widget __detail(String title, String subTitle) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ),
        Text(
          subTitle,
          textAlign: TextAlign.right,
          style: GicTextStyle.h6.copyWith(color: GicColors.black2),
        ),
      ],
    );
  }
}
