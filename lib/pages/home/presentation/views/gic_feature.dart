import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/routes/route_group/affiliate_routes.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/routes/route_group/kyc_routes.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_webview.dart';
import 'package:styled_widget/styled_widget.dart';

class GicFeature extends GetView<HomeController> {
  const GicFeature({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _btnFeature(
              iconWidget: _icon(Assets.gicTradeMoneyImage),
              label: 'GIC\nTrade',
              focusNode: controller.fcGicTrade,
              onTap: () {
                _goToRoute(
                  route: GicTradeRoutes.main,
                  isAuthenticated: true,
                );
              },
            ),
            _btnFeature(
              iconWidget: _icon(Assets.gicSocialTradeImage),
              label: 'GIC\nSocial Trade',
              focusNode: controller.fcGicSocialTrade,
              onTap: () => _goToRoute(
                route: SocialTradeRoutes.main,
                isAuthenticated: false,
              ),
            ),
            _btnFeature(
              iconWidget: _icon(Assets.gicSignalImage).rotate(angle: 75),
              label: 'GIC\nSignal',
              focusNode: controller.fcGicSignal,
              onTap: () => _goToRoute(
                route: SignalRoutes.main,
                isAuthenticated: false,
              ),
            ),
            _btnFeature(
              iconWidget: _icon(Assets.gicAcademyImage),
              label: 'GIC\nAcademy',
              focusNode: controller.fcGicAcademy,
              onTap: () => _goToRoute(
                route: AcademyRoutes.main,
                isAuthenticated: false,
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _btnFeature(
              iconWidget: _icon(Assets.gicMt5),
              label: 'Trade\nNow',
              onTap: () async {
                // if (Platform.isIOS) {
                //   Get.to(() => IosFeatureNotAvailable(title: 'MT5'.tr));
                //   return;
                // }

                if (!AuthTokenService.to.isAuthenticatedValue) {
                  await Get.toNamed(Routes.login);
                  return;
                }
                Get.to(
                  () => DefaultWebview(
                    isJavascriptUnrestricted: true,
                    onWillPop: () async => false,
                    title: 'MT5',
                    url: 'https://trade.gicindonesia.com',
                  ),
                );
              },
            ),
            _btnFeature(
              iconWidget: _icon(Assets.gicAffiliateImage),
              label: 'GIC\nAffiliate',
              focusNode: controller.fcGicAffiliate,
              onTap: () => _goToRoute(
                route: AffiliateRoutes.main,
                isAuthenticated: true,
              ),
            ),
            _btnFeature(
              iconWidget: _icon(Assets.gicVerse),
              label: 'GIC\nVerse',
              focusNode: controller.fcGicVerse,
              onTap: () {
                if (Platform.isIOS &&
                    AuthTokenService.to.isAuthenticated.isFalse) {
                  Get.toNamed(Routes.login);
                  return;
                }

                GicVerseRoutes.goToMain();

                // _goToRoute(
                //   route: GicVerseRoutes.main,
                //   isAuthenticated: false,
                // );
              },
            ),
            _btnFeature(
              iconWidget: _icon(Assets.bridge),
              label: 'GIC\nBridge',
              focusNode: controller.fcGicBridge,
              onTap: () => UserInfoUtils().nextUserJourney(
                journeyCompleteCallback: () => Get.toNamed(Routes.bridge),
              ),
            ),
            // _btnFeature(
            //   iconWidget: _icon(Assets.gicFeatureMore),
            //   label: 'More',
            //   onTap: () => _showMoreFeature(),
            // ),
          ],
        ).padding(top: 13),
      ],
    );
  }

  Widget _btnFeature({
    required Widget iconWidget,
    required String label,
    VoidCallback? onTap,
    FocusNode? focusNode,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        iconWidget,
        Text(
          label,
          textAlign: TextAlign.center,
          style: GicTextStyle.body4.copyWith(color: GicColors.black1),
        ),
      ],
    )
        .padding(vertical: 4)
        .ripple(enable: onTap != null)
        .gestures(onTap: onTap)
        .parent(
          ({required Widget child}) => Focus(
            focusNode: focusNode,
            child: child,
          ),
        );
  }

  Future<void> _goToRoute({
    required String route,
    bool isAuthenticated = false,
    bool needKycApprove = false,
  }) async {
    final String routes;
    if (isAuthenticated) {
      routes =
          AuthTokenService.to.isAuthenticated.isTrue ? route : Routes.login;
    } else if (needKycApprove) {
      routes = UserInfoUtils().isKycApproved ? route : KycRoutes.main;
    } else {
      routes = route;
    }

    if (Get.isDialogOpen ?? false) {
      Get.back(closeOverlays: true);
    }

    await Get.toNamed(routes);
  }

  Widget _icon(String imageAsset, {double? size}) {
    return DefaultImageAsset(
      asset: imageAsset,
      width: size ?? 72.r,
      height: size ?? 72.r,
    );
  }

  Future<void> _showMoreFeature() async {
    Get.dialog(
      Dialog(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text('GIC Academy'.tr),
              leading: _icon(Assets.gicAcademyImage),
              contentPadding: const EdgeInsets.symmetric(vertical: 4),
              onTap: () => _goToRoute(
                route: AcademyRoutes.main,
                isAuthenticated: false,
              ),
            ),
            const Divider(height: 1),
            ListTile(
              title: Text('GIC Affiliate'.tr),
              leading: _icon(Assets.gicAffiliateImage),
              contentPadding: const EdgeInsets.symmetric(vertical: 4),
              onTap: () => _goToRoute(
                route: AffiliateRoutes.main,
                isAuthenticated: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
