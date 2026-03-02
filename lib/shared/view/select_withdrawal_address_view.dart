import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/crypto_recipient_address_entity.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class SelectWithdrawalAddressView extends StatelessWidget {
  final List<CryptoRecipientAddressEntity> listAddress;
  final CryptoRecipientAddressEntity? selectedAddress;
  final Function(CryptoRecipientAddressEntity value) onSelect;

  const SelectWithdrawalAddressView({
    Key? key,
    required this.listAddress,
    required this.selectedAddress,
    required this.onSelect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'cryptoTransfer.send.wdAddress'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return ListView.separated(
      itemCount: listAddress.length,
      separatorBuilder: (_, __) => const Divider(
        color: GicColors.black5,
        thickness: 4,
        height: 1,
      ),
      itemBuilder: (_, i) {
        final currItem = listAddress[i];
        return listAddressItem(currItem);
      },
    ).paddingSymmetric(vertical: 4);
  }

  Widget listAddressItem(CryptoRecipientAddressEntity item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 6),
        Text(item.label, style: GicTextStyle.body5).padding(horizontal: 16),
        const SizedBox(height: 4),
        ListTile(
          dense: true,
          horizontalTitleGap: 16,
          minVerticalPadding: 0,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                item.currency.name,
                style: GicTextStyle.body2,
              ),
              const SizedBox(width: 4),
              Text(
                item.network.name,
                style: GicTextStyle.caption2.copyWith(color: GicColors.orange1),
              ).padding(horizontal: 4, vertical: 2).decorated(
                    color: GicColors.black5,
                    borderRadius: BorderRadius.circular(2),
                  ),
            ],
          ),
          subtitle: Text(
            item.address,
            style: GicTextStyle.body5.copyWith(color: GicColors.black3),
          ),
          leading: DefaultImageNetwork(
            imageUrl: item.currency.leading,
            width: 48,
            height: 48,
          ),
          trailing: Visibility(
            visible: selectedAddress == item,
            child: SvgPicture.asset(
              Assets.check,
              width: 20,
              height: 20,
              colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
            ),
          ),
          onTap: () {
            onSelect(item);
            Get.back();
          },
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
