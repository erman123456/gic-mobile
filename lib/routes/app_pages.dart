import 'package:get/get.dart';
import 'package:gic_mobile/pages/bridge/bindings/bridge_binding.dart';
import 'package:gic_mobile/pages/bridge/presentation/view/bridge_view.dart';
import 'package:gic_mobile/pages/deposit/bindings/deposit_binding.dart';
import 'package:gic_mobile/pages/deposit/presentation/views/new/deposit_new_view.dart';
import 'package:gic_mobile/pages/error/maintenance_page.dart';
import 'package:gic_mobile/pages/error/no_connection_page.dart';
import 'package:gic_mobile/pages/error/not_found_page.dart';
import 'package:gic_mobile/pages/exchange/bindings/exchange_binding.dart';
import 'package:gic_mobile/pages/exchange/presentation/view/exchange_view.dart';
import 'package:gic_mobile/pages/forex_calendar/bindings/forex_calendar_binding.dart';
import 'package:gic_mobile/pages/forex_calendar/presentation/views/forex_calendar_view.dart';
import 'package:gic_mobile/pages/fund_transfer/bindings/fund_transfer_binding.dart';
import 'package:gic_mobile/pages/fund_transfer/presentation/views/fund_transfer_view.dart';
import 'package:gic_mobile/pages/home/bindings/home_binding.dart';
import 'package:gic_mobile/pages/login/bindings/login_binding.dart';
import 'package:gic_mobile/pages/login/presentation/views/login_view.dart';
import 'package:gic_mobile/pages/login/presentation/views/reset_password_view.dart';
import 'package:gic_mobile/pages/main/bindings/main_binding.dart';
import 'package:gic_mobile/pages/main/presentation/views/main_view.dart';
import 'package:gic_mobile/pages/notification/bindings/notification_binding.dart';
import 'package:gic_mobile/pages/onboarding/bindings/onboarding_bindings.dart';
import 'package:gic_mobile/pages/onboarding/presentation/views/onboarding_view.dart';
import 'package:gic_mobile/pages/pin/bindings/pin_binding.dart';
import 'package:gic_mobile/pages/pin/presentation/views/pin_view.dart';
import 'package:gic_mobile/pages/profile/bindings/profile_binding.dart';
import 'package:gic_mobile/pages/register/bindings/email_verification_binding.dart';
import 'package:gic_mobile/pages/register/bindings/otp_verification_binding.dart';
import 'package:gic_mobile/pages/register/bindings/register_binding.dart';
import 'package:gic_mobile/pages/register/presentation/view/email_verification_view.dart';
import 'package:gic_mobile/pages/register/presentation/view/otp_verification_view.dart';
import 'package:gic_mobile/pages/register/presentation/view/register_view.dart';
import 'package:gic_mobile/pages/splash/bindings/splash_binding.dart';
import 'package:gic_mobile/pages/splash/presentation/views/splash_view.dart';
import 'package:gic_mobile/pages/voucher_p2p/bindings/voucher_p2p_binding.dart';
import 'package:gic_mobile/pages/voucher_p2p/presentation/views/voucher_p2p_view.dart';
import 'package:gic_mobile/pages/wallet/bindings/wallet_bindings.dart';
import 'package:gic_mobile/pages/withdraw/bindings/withdraw_binding.dart';
import 'package:gic_mobile/pages/withdraw/presentation/views/withdraw_view.dart';
import 'package:gic_mobile/routes/middleware/auth_middleware.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/routes/route_group/affiliate_routes.dart';
import 'package:gic_mobile/routes/route_group/competition_routes.dart';
import 'package:gic_mobile/routes/route_group/crypto_transfer_routes.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/routes/route_group/notification_routes.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';

import 'route_group/gic_trade_routes.dart';
import 'route_group/kyc_routes.dart';
import 'route_group/profile_routes.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.splash;

  static final routes = [
    GetPage(
      name: Routes.noConnection,
      page: () => const NoConnectionPage(),
    ),
    GetPage(
      name: Routes.maintenance,
      page: () => const MaintenancePage(),
    ),
    GetPage(
      name: Routes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.onboard,
      page: () => const OnboardingView(),
      binding: OnboardingBindings(),
    ),
    GetPage(
      name: Routes.main,
      page: () => const MainView(),
      bindings: [
        MainBindings(),
        HomeBinding(),
        WalletBinding(),
        NotificationBinding(),
        ProfileBinding(),
      ],
    ),
    GetPage(
      name: Routes.forexCalendar,
      page: () => const ForexCalendarView(),
      binding: ForexCalendarBinding(),
    ),
    GetPage(
      name: Routes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
      // middlewares: [EnsureNotAuthedMiddleware()],
      children: [
        GetPage(
          name: Routes.resetPassword,
          page: () => const ResetPasswordView(),
        ),
      ],
    ),
    GetPage(
      name: Routes.register,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: Routes.emailVerification,
      page: () => const EmailVerificationView(),
      binding: EmailVerificationBinding(),
    ),
    GetPage(
      name: Routes.otpVerification,
      page: () => const OtpVerificationView(),
      binding: OtpVerificationBinding(),
    ),
    NotificationRoutes.getPage(),
    GetPage(
      name: Routes.pin,
      page: () => const PinView(),
      binding: PinBinding(),
    ),
    GetPage(
      name: Routes.deposit,
      page: () => const DepositNewView(),
      binding: DepositBinding(),
      middlewares: [EnsureAuthMiddleware()],
    ),
    GetPage(
      name: Routes.withdraw,
      page: () => const WithdrawView(),
      binding: WithdrawBinding(),
      middlewares: [EnsureAuthMiddleware()],
    ),
    GetPage(
      name: Routes.exchange,
      page: () => const ExchangeView(),
      binding: ExchangeBinging(),
    ),
    GetPage(
      name: Routes.fundTransfer,
      page: () => const FundTransferView(),
      binding: FundTransferBinding(),
    ),
    GetPage(
      name: Routes.voucherP2p,
      page: () => const VoucherP2pView(),
      binding: VoucherP2pBinding(),
    ),
    GetPage(
      name: Routes.bridge,
      page: () => const BridgeView(),
      binding: BridgeBinding(),
    ),
    AcademyRoutes.getPage(),
    AffiliateRoutes.getPage(),
    CompetitionRoutes.getPage(),
    CryptoTransferRoutes.getPage(),
    GicTradeRoutes.getPage(),
    GicVerseRoutes.getPage(),
    KycRoutes.getPage(),
    ProfileRoutes.getPage(),
    SignalRoutes.getPage(),
    SocialTradeRoutes.getPage(),
  ];

  static final unknownRoute = GetPage(
    name: '/not-found',
    page: () => const NotFoundPage(),
  );
}
