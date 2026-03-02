import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/fund_transfer/domain/entity/fund_transfer_account_entity.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:styled_widget/styled_widget.dart';

typedef OnItemTap = bool Function(FundTransferAccountEntity);

/// Will return [String] on item tap
class AccountSelectView extends StatelessWidget {
  final String appBarTitle;
  final bool? dense;

  final List<FundTransferAccountEntity> accountList;
  final String? selectedValue;

  /// override on tap behaviour
  /// it requires a boolean return, if true it will close the page then return value
  /// you can set it to [null] to use default on tap behaviour
  final OnItemTap? onItemTap;

  const AccountSelectView({
    Key? key,
    required this.appBarTitle,
    this.dense,
    required this.accountList,
    required this.selectedValue,
    this.onItemTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: appBarTitle),
      body: ListView.separated(
        itemCount: accountList.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (_, i) {
          final currItem = accountList[i];
          return ListTile(
            dense: dense,
            title: Text(currItem.name),
            subtitle: _buildAccountInfo(currItem),
            trailing: Visibility(
              visible: currItem.value == selectedValue,
              child: SvgPicture.asset(
                Assets.check,
                colorFilter:
                    const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
              ),
            ),
            onTap: () {
              if (onItemTap != null) {
                final isBackAndSendResult = onItemTap?.call(currItem);

                if (isBackAndSendResult ?? false) {
                  Get.back<String>(result: currItem.value);
                }

                return;
              }

              Get.back<String>(result: currItem.value);
            },
          );
        },
      ),
    );
  }

  Widget _buildAccountInfo(FundTransferAccountEntity currItem) {
    return Row(
      children: [
        Text('Balance: ${currItem.balance}'),
        Visibility(
          visible: currItem.credit != null,
          child: Text('Credit: ${currItem.credit}').padding(left: 14),
        ),
      ],
    );
  }
}
