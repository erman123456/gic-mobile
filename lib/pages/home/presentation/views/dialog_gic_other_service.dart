import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/shared/widget/information_dialog.dart';
import 'package:styled_widget/styled_widget.dart';

class DialogGicOtherService extends GetView<HomeController> {
  const DialogGicOtherService({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InformationDialog(
      content: ListView.separated(
        shrinkWrap: true,
        itemCount: _listMenu.length,
        separatorBuilder: (_, __) => const Divider(height: 2),
        itemBuilder: (_, i) => _listMenu[i],
      ),
    ).width(double.infinity);
  }

  List<Widget> get _listMenu => [
        _menuItem(
          title: 'Pulsa/Token'.tr,
          subtitle: 'Beli pulsa dan token PLN'.tr,
          iconPath: Assets.pulsa,
          onTap: () => controller.unimplementedService(),
        ),
        _menuItem(
          title: 'Paket Data'.tr,
          subtitle: 'Beli paket data seluler'.tr,
          iconPath: Assets.dataPlan,
          onTap: () => controller.unimplementedService(),
        ),
        _menuItem(
          title: 'Tagihan'.tr,
          subtitle: 'Bayar berbagai tagihan'.tr,
          iconPath: Assets.billing,
          onTap: () => controller.unimplementedService(),
        ),
        _menuItem(
          title: 'Game TopUp'.tr,
          subtitle: 'Beli voucher game'.tr,
          iconPath: Assets.gameTopUp,
          onTap: () => controller.unimplementedService(),
        ),
        // _menuItem(
        //   title: 'Acuity Trading Webview'.tr,
        //   subtitle: 'Testing widget'.tr,
        //   iconPath: Assets.pulsa,
        //   onTap: () async {
        //     const url =
        //         'https://dashboard.acuitytrading.com/widget/marketalerts?lang=en-GB&apikey=cc5ec439-1ffe-42f3-a3cb-05e90ed3cbb1';
        //     const defaultWebview = DefaultWebview(url: url);
        //
        //     await Get.to(defaultWebview);
        //
        //     getBackToMain(thenToHome: true);
        //   },
        // ),
      ];

  Widget _menuItem({
    required String title,
    required String subtitle,
    required String iconPath,
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      title: Text(title),
      subtitle: Text(subtitle),
      leading: Styled.widget(
        child: SvgPicture.asset(
          iconPath,
          width: 32,
          height: 32,
          alignment: Alignment.center,
        ),
      ).height(double.infinity),
    );
  }
}
