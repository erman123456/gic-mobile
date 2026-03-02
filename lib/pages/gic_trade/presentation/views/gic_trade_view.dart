import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/gic_trade_controller.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/list_gic_trade.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

class GicTradeView extends GetView<GicTradeController> {
  const GicTradeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'GIC Trade'.tr),
      body: Obx(
        () => Stack(
          children: [
            Styled.widget(
              child: SvgPicture.asset(
                Assets.bgLineAbstract,
                fit: BoxFit.cover,
              ),
            ).height(180).width(double.infinity),
            _buildCard(),
            Text(
              '${'gicTrade.selectAccount'.tr}:'.tr,
              style: GicTextStyle.caption1.copyWith(color: GicColors.black1),
            ).marginOnly(top: 196, left: 16),
            const Divider().marginOnly(top: 220),
            _buildList(),
          ],
        ),
      ),
      bottomNavigationBar: DefaultSubmitButton(
        label: 'gicTrade.addAccount'.tr,
        onTap: () => UserInfoUtils().nextUserJourney(
          journeyCompleteCallback: () => GicTradeRoutes.goToRequest(),
        ),
      ),
    );
  }

  AppBar _customAppBar(Color backBtnColor, Color bgColor, Color textColor) {
    return AppBar(
      systemOverlayStyle: SystemUiOverlayStyle.light,
      elevation: 1,
      backgroundColor: backBtnColor,
      leading: IconButton(
        icon: SvgPicture.asset(
          Assets.lIconlyArrowLeft,
          colorFilter: ColorFilter.mode(bgColor, BlendMode.srcIn),
          width: 24,
          height: 24,
        ),
        onPressed: () => Get.back(),
      ),
      title: Text(
        'GIC Trade',
        style: GicTextStyle.caption1.copyWith(color: textColor),
      ),
    );
  }

  Widget _buildCard() {
    final lists = controller.accountsList;
    if (controller.isShimmer.value) {
      return const DefaultShimmer(
        width: 320,
        height: 160,
      ).alignment(Alignment.topCenter).marginOnly(top: 5);
    } else {
      if (lists.isEmpty) {
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          child: SizedBox(
            width: 320,
            height: 160,
            child: Text(
              'gicTrade.noDetail'.tr,
              style: GicTextStyle.h5.copyWith(color: GicColors.black2),
            ).center(),
          ),
        ).alignment(Alignment.topCenter).marginOnly(top: 5);
      } else {
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          child: SizedBox(
            width: 320,
            height: 160,
            child: Stack(children: [
              const Align(
                alignment: Alignment.topRight,
                child: Icon(Icons.info_outline, color: GicColors.orange1),
              ).gestures(
                onTap: () =>
                    // Get.toNamed(Routes.gicTrade + Routes.gicTradeDetail),
                    GicTradeRoutes.goToDetail(),
              ),
              Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      controller.type.value,
                      style: GicTextStyle.caption2
                          .copyWith(color: GicColors.black2),
                    ).marginOnly(top: 20),
                    Text(
                      controller.firstName.value,
                      style: GicTextStyle.h6.copyWith(color: GicColors.black1),
                    ).marginOnly(bottom: 6),
                    RichText(
                      text: TextSpan(
                        text: '${controller.loginNumber.value} ',
                        style: GicTextStyle.label
                            .copyWith(color: GicColors.black2),
                        children: [
                          TextSpan(
                            text: controller.server.value,
                            style: GicTextStyle.label
                                .copyWith(color: GicColors.black2),
                          ),
                        ],
                      ),
                    ),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: '${controller.accessPoint.value} ',
                        style: GicTextStyle.label
                            .copyWith(color: GicColors.black2),
                        children: [
                          TextSpan(
                            text: controller.leverage.value,
                            style: GicTextStyle.label
                                .copyWith(color: GicColors.black2),
                          ),
                        ],
                      ),
                    ),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: '${controller.balance.value} ',
                        style:
                            GicTextStyle.h4.copyWith(color: GicColors.black1),
                        children: [
                          TextSpan(
                            text: 'GICT Coin',
                            style: GicTextStyle.h4
                                .copyWith(color: GicColors.black1),
                          ),
                        ],
                      ),
                    ).marginOnly(top: 12),
                  ],
                ),
              ),
            ]),
          ),
        ).alignment(Alignment.topCenter).marginOnly(top: 5);
      }
    }
  }

  Widget _buildList() {
    final lists = controller.accountsList;
    if (controller.isShimmer.value) {
      return const CircularProgressIndicator().center();
    } else {
      if (lists.isEmpty == true) {
        return Center(
          child: PageBlankView(
            title: 'gicTrade.nothing.title'.tr,
            subTitle: 'gicTrade.nothing.subTitle'.tr,
            imageSvg: Assets.panaIllustInvestmentData,
          ),
        ).marginOnly(top: 130);
      } else {
        return SizedBox(
          child: ListView.builder(
            itemCount: lists.length,
            itemBuilder: (context, index) {
              final currItem = lists[index];
              final accountNumber = currItem.accountNumber;
              final accountType = currItem.accountType;
              final typeId = currItem.typeId;
              final iconPath = currItem.image;
              return ListGicTrade(
                id: accountNumber,
                accountType: accountType,
                iconPath: iconPath,
                onTap: () async {
                  Get.dialog(const Center(child: CircularProgressIndicator()));

                  await controller.onTapAccountDetails(
                    '$accountNumber',
                    typeId,
                  );

                  if (Get.isDialogOpen ?? false) {
                    Get.back();
                  }

                  // Get.toNamed(Routes.gicTrade + Routes.gicTradeDetail);
                  GicTradeRoutes.goToDetail();
                },
              );
            },
          ),
        ).marginOnly(top: 230);
      }
    }
  }
}
