import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';

abstract class TraderAccountSelectAbstract {
  late String image;
  late String accountType;
  late int accountNumber;
  double? equity;
  double? balance;
}

class TraderAccountSelectView extends StatelessWidget {
  final List<TraderAccountSelectAbstract> traderAccountList;
  final TraderAccountSelectAbstract? traderAccountSelected;

  final Function(TraderAccountSelectAbstract)? onSelected;

  const TraderAccountSelectView({
    Key? key,
    required this.traderAccountList,
    required this.traderAccountSelected,
    this.onSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'label.selectAccount'.tr),
      body: traderAccountList.isEmpty ? _emptyBody() : _body(),
      bottomNavigationBar: traderAccountList.isEmpty
          ? DefaultSubmitButton(
              label: 'btnCreateTradeAccount'.tr,
              onTap: () => Get.offAndToNamed(GicTradeRoutes.main),
            )
          : null,
    );
  }

  Widget _body() {
    return Obx(
      () => ListView.separated(
        itemCount: traderAccountList.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (_, i) {
          final currItem = traderAccountList[i];
          final isSelected =
              traderAccountSelected?.accountNumber == currItem.accountNumber;
          return ListTile(
            leading: DefaultImageNetwork(
              imageUrl: currItem.image,
              width: 48,
              height: 48,
            ),
            title: Text(
              "${currItem.accountType} - ${currItem.accountNumber}",
              style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
            ),
            subtitle: Text(
              'Equity: ${(currItem.equity ?? 0).toPriceFormat()} GICT',
            ),
            trailing: Visibility(
              visible: isSelected,
              child: SvgPicture.asset(
                Assets.check,
                colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
              ),
            ),
            onTap: () {
              onSelected?.call(currItem);
              Get.back();
            },
          );
        },
      ),
    );
  }

  Widget _emptyBody() {
    return Center(
      child: PageBlankView(
        title: 'gicTrade.nothing.title'.tr,
        subTitle: 'gicTrade.nothing.subTitle'.tr,
        imageSvg: Assets.panaIllustInvestmentData,
      ),
    );
  }
}
