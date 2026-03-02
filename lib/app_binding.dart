import 'package:get/get.dart';
import 'package:gic_mobile/constants/app_configs.dart';
import 'package:gic_mobile/pages/academy/data/academy_repository.dart';
import 'package:gic_mobile/pages/academy/data/provider/academy_provider.dart';
import 'package:gic_mobile/pages/affiliate/data/affiliate_provider.dart';
import 'package:gic_mobile/pages/affiliate/data/affiliate_repository.dart';
import 'package:gic_mobile/pages/bridge/data/bridge_provider.dart';
import 'package:gic_mobile/pages/bridge/data/bridge_repository.dart';
import 'package:gic_mobile/pages/common/repository/faq_repository.dart';
import 'package:gic_mobile/pages/common/provider/faq_provider.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/common/provider/option_date_filter_provider.dart';
import 'package:gic_mobile/pages/common/provider/public_file_provider.dart';
import 'package:gic_mobile/pages/common/repository/common_repository.dart';
import 'package:gic_mobile/pages/crypto_transfer/data/crypto_transfer_provider.dart';
import 'package:gic_mobile/pages/crypto_transfer/data/crypto_transfer_repo.dart';
import 'package:gic_mobile/pages/deposit/data/deposit_provider.dart';
import 'package:gic_mobile/pages/deposit/data/deposit_repository.dart';
import 'package:gic_mobile/pages/exchange/data/exchange_provider.dart';
import 'package:gic_mobile/pages/exchange/data/exchange_repository.dart';
import 'package:gic_mobile/pages/forex_calendar/data/forex_calendar_provider.dart';
import 'package:gic_mobile/pages/forex_calendar/data/forex_calendar_repo.dart';
import 'package:gic_mobile/pages/fund_transfer/data/fund_transfer_repository.dart';
import 'package:gic_mobile/pages/gic_verse/data/gic_verse_repository.dart';
import 'package:gic_mobile/pages/gic_verse/data/provider/gic_verse_provider.dart';
import 'package:gic_mobile/pages/gic_verse/data/provider/gic_verse_v1_provider.dart';
import 'package:gic_mobile/pages/home/data/home_repository.dart';
import 'package:gic_mobile/pages/home/data/provider/call_to_action_provider.dart';
import 'package:gic_mobile/pages/home/data/provider/slide_provider.dart';
import 'package:gic_mobile/pages/kyc/data/kyc_provider.dart';
import 'package:gic_mobile/pages/kyc/data/kyc_repository.dart';
import 'package:gic_mobile/pages/login/data/login_provider.dart';
import 'package:gic_mobile/pages/login/data/login_repository.dart';
import 'package:gic_mobile/pages/notification/data/notification_provider.dart';
import 'package:gic_mobile/pages/notification/data/notification_repo.dart';
import 'package:gic_mobile/pages/onboarding/data/onboarding_provider.dart';
import 'package:gic_mobile/pages/onboarding/data/onboarding_repository.dart';
import 'package:gic_mobile/pages/pin/data/pin_repository.dart';
import 'package:gic_mobile/pages/profile/data/provider/notification_status_provider.dart';
import 'package:gic_mobile/pages/profile/data/provider/sosmed_provider.dart';
import 'package:gic_mobile/pages/profile/data/repo/manage_address_repository.dart';
import 'package:gic_mobile/pages/profile/data/repo/sosmed_repository.dart';
import 'package:gic_mobile/pages/signal/data/provider/post_provider.dart';
import 'package:gic_mobile/pages/signal/data/provider/signal_provider.dart';
import 'package:gic_mobile/pages/signal/data/signal_repo.dart';
import 'package:gic_mobile/pages/splash/data/splash_provider.dart';
import 'package:gic_mobile/pages/competition/data/competition_provider.dart';
import 'package:gic_mobile/pages/competition/data/competition_repository.dart';
import 'package:gic_mobile/pages/fund_transfer/data/fund_transfer_provider.dart';
import 'package:gic_mobile/pages/gic_trade/data/gic_trade_provider.dart';
import 'package:gic_mobile/pages/gic_trade/data/gic_trade_repository.dart';
import 'package:gic_mobile/pages/profile/data/provider/user_info_provider.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_provider.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_repository.dart';
import 'package:gic_mobile/pages/splash/data/splash_repository.dart';
import 'package:gic_mobile/pages/voucher_p2p/data/voucher_p2p_provider.dart';
import 'package:gic_mobile/pages/voucher_p2p/data/voucher_p2p_repository.dart';
import 'package:gic_mobile/pages/wallet/data/wallet_provider.dart';
import 'package:gic_mobile/pages/wallet/data/wallet_repository.dart';
import 'package:gic_mobile/pages/webinar/data/webinar_provider.dart';
import 'package:gic_mobile/pages/webinar/data/webinar_repository.dart';
import 'package:gic_mobile/pages/withdraw/data/withdraw_provider.dart';
import 'package:gic_mobile/pages/withdraw/data/withdraw_repo.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/services/connectivity_check_service.dart';
import 'package:gic_mobile/pages/pin/data/pin_provider.dart';
import 'package:gic_mobile/pages/profile/data/provider/bank_provider.dart';
import 'package:gic_mobile/pages/profile/data/provider/currency_provider.dart';
import 'package:gic_mobile/pages/profile/data/provider/language_provider.dart';
import 'package:gic_mobile/pages/profile/data/provider/password_provider.dart';
import 'package:gic_mobile/pages/profile/data/repo/profile_repository.dart';
import 'package:gic_mobile/pages/profile/data/repo/security_repository.dart';
import 'package:gic_mobile/pages/profile/data/repo/setting_repository.dart';
import 'package:gic_mobile/pages/register/data/register_provider.dart';
import 'package:gic_mobile/pages/register/data/register_repository.dart';
import 'package:gic_mobile/pages/common/provider/app_features_provider.dart';

import 'pages/profile/data/provider/support_provider.dart';
import 'pages/profile/data/repo/support_repository.dart';

class AppBinding extends Bindings {
  static const tagApiClientV2 = 'ApiClientV2';

  @override
  void dependencies() {
    Get.put(ConnectivityCheckService(), permanent: true);

    Get.put(AuthTokenService(), permanent: true);
    Get.put(
      ApiClientService(AppConfigs.portalBaseUrl, Get.find()),
      permanent: true,
    );
    Get.put(
      ApiClientService(AppConfigs.portalBaseUrlV2, Get.find()),
      permanent: true,
      tag: tagApiClientV2,
    );

    /// This provider is used by [user_info_utils.dart] helper. Better
    /// initialize it as singleton.
    Get.put<IUserInfoProvider>(UserInfoProvider(Get.find()), permanent: true);

    allRepoBinding();
  }

  Future<void> allRepoBinding() async {
    // PROVIDER
    Get.put<ISplashProvider>(SplashProvider(Get.find()), permanent: true);
    Get.put<IFAQProvider>(FAQProvider(Get.find()), permanent: true);
    Get.put<IPublicFileProvider>(PublicFileProvider(Get.find()),
        permanent: true);
    Get.put<IInfoGuideProvider>(InfoGuideProvider(Get.find()), permanent: true);

    Get.put<IGicTradeProvider>(GicTradeProvider(Get.find()), permanent: true);
    Get.put<ISocialTradeProvider>(SocialTradeProvider(Get.find()),
        permanent: true);
    Get.put<IAffiliateProvider>(AffiliateProvider(Get.find()), permanent: true);
    Get.put<ICompetitionProvider>(CompetitionProvider(Get.find()),
        permanent: true);
    Get.put<IFundTransferProvider>(FundTransferProvider(Get.find()),
        permanent: true);

    Get.put<IWalletProvider>(WalletProvider(Get.find()), permanent: true);

    Get.put<IBankProvider>(BankProvider(Get.find()), permanent: true);
    Get.put<ILanguageProvider>(LanguageProvider(Get.find()), permanent: true);
    Get.put<ICurrencyProvider>(CurrencyProvider(Get.find()), permanent: true);
    Get.put<IRegisterProvider>(RegisterProvider(Get.find()), permanent: true);
    Get.put<IPinProvider>(PinProvider(Get.find()), permanent: true);
    Get.put<IPasswordProvider>(PasswordProvider(Get.find()), permanent: true);
    Get.put<INotificationStatusProvider>(
      NotificationStatusProvider(Get.find()),
      permanent: true,
    );

    Get.put<ISosmedProvider>(SosmedProvider(Get.find()), permanent: true);

    Get.put<ISupportProvider>(SupportProvider(Get.find()), permanent: true);

    Get.put<IAcademyProvider>(AcademyProvider(Get.find()), permanent: true);

    Get.put<IWebinarProvider>(WebinarProvider(Get.find()), permanent: true);

    Get.put<IBridgeProvider>(BridgeProvider(Get.find()), permanent: true);

    Get.put<ICryptoTransferProvider>(CryptoTransferProvider(Get.find()),
        permanent: true);

    Get.put<IDepositProvider>(DepositProvider(Get.find()), permanent: true);

    Get.put<IExchangeProvider>(ExchangeProvider(Get.find()), permanent: true);

    Get.put<IForexCalendarProvider>(ForexCalendarProvider(Get.find()),
        permanent: true);

    Get.put<ISignalProvider>(SignalProvider(Get.find()), permanent: true);

    Get.put<ISlideProvider>(NewsProvider(Get.find()), permanent: true);
    Get.put<IHomePromoProvider>(HomePromoProvider(Get.find()), permanent: true);

    Get.put<IKycProvider>(KycProvider(Get.find()), permanent: true);

    Get.put<ILoginProvider>(LoginProvider(Get.find()), permanent: true);

    Get.put<INotificationProvider>(NotificationProvider(Get.find()),
        permanent: true);

    Get.put<IOnboardingProvider>(OnboardingProvider(Get.find()),
        permanent: true);

    Get.put<IPostProvider>(PostProvider(Get.find()), permanent: true);

    Get.put<IVoucherP2pProvider>(VoucherP2pProvider(Get.find()),
        permanent: true);

    Get.put<IWithdrawProvider>(WithdrawProvider(Get.find()), permanent: true);

    Get.put<IGicVerseV1Provider>(GicVerseV1Provider(Get.find()),
        permanent: true);
    Get.put<IGicVerseProvider>(GicVerseProvider(Get.find(tag: tagApiClientV2)),
        permanent: true);

    Get.put<IAppFeaturesProvider>(AppFeaturesProvider(Get.find()),
        permanent: true);

    Get.put<IOptionDateFilterProvider>(OptionDateFilterProvider(Get.find()),
        permanent: true);

    // REPO
    Get.put<IWalletRepository>(WalletRepository(Get.find()), permanent: true);
    Get.put<IFAQRepository>(FAQRepository(Get.find()), permanent: true);
    Get.put<ISplashRepository>(SplashRepository(Get.find()), permanent: true);

    Get.put<IProfileRepository>(ProfileRepository(Get.find(), Get.find()),
        permanent: true);

    Get.put<IRegisterRepository>(
        RegisterRepository(Get.find(), Get.find(), Get.find()),
        permanent: true);

    Get.put<ISecurityRepository>(SecurityRepository(Get.find(), Get.find()),
        permanent: true);

    Get.put<ISettingRepository>(
        SettingRepository(
          Get.find(),
          Get.find(),
          Get.find(),
          Get.find(),
          Get.find(),
          Get.find(),
        ),
        permanent: true);

    Get.put<ISosmedRepository>(SosmedRepository(Get.find()), permanent: true);

    Get.put<ISupportRepository>(SupportRepository(Get.find(), Get.find()),
        permanent: true);

    Get.put<IPinRepository>(PinRepository(Get.find()), permanent: true);

    Get.put<IAcademyRepository>(AcademyRepository(Get.find()), permanent: true);

    Get.put<IWebinarRepository>(WebinarRepository(Get.find()), permanent: true);

    Get.put<IBridgeRepository>(
        BridgeRepository(
          Get.find(),
          Get.find(),
          Get.find(),
        ),
        permanent: true);

    Get.put<ICryptoTransferRepository>(
        CryptoTransferRepository(
          Get.find(),
          Get.find(),
          Get.find(),
        ),
        permanent: true);

    Get.put<IDepositRepository>(
        DepositRepository(
          Get.find(),
          Get.find(),
          Get.find(),
          Get.find(),
        ),
        permanent: true);

    Get.put<IExchangeRepository>(
        ExchangeRepository(
          Get.find(),
          Get.find(),
          Get.find(),
        ),
        permanent: true);

    Get.put<IForexCalendarRepository>(ForexCalendarRepository(Get.find()),
        permanent: true);

    Get.put<IFundTransferRepository>(FundTransferRepository(Get.find()),
        permanent: true);

    Get.put<IHomeRepository>(
      HomeRepository(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      permanent: true,
    );

    Get.put<IKycRepository>(KycRepository(Get.find(), Get.find()),
        permanent: true);

    Get.put<ILoginRepository>(
        LoginRepository(Get.find(), Get.find(), Get.find()),
        permanent: true);

    Get.put<INotificationRepository>(
      NotificationRepository(Get.find()),
      permanent: true,
    );

    Get.put<IOnboardingRepository>(OnboardingRepository(Get.find()),
        permanent: true);

    Get.put<ISignalRepository>(
      SignalRepository(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      permanent: true,
    );

    Get.put<IVoucherP2pRepository>(VoucherP2pRepository(Get.find()));

    Get.put<IWithdrawRepository>(
      WithdrawRepository(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      permanent: true,
    );

    Get.put<IGicTradeRepository>(
      GicTradeRepository(Get.find(), Get.find(), Get.find()),
      permanent: true,
    );
    Get.put<IAffiliateRepository>(
      AffiliateRepository(Get.find(), Get.find()),
      permanent: true,
    );
    Get.put<ICompetitionRepository>(
      CompetitionRepository(
          Get.find(), Get.find(), Get.find(), Get.find(), Get.find()),
      permanent: true,
    );
    Get.put<ISocialTradeRepository>(
      SocialTradeRepository(Get.find(), Get.find(), Get.find(), Get.find()),
      permanent: true,
    );

    Get.put<IGicVerseRepository>(
        GicVerseRepository(
          Get.find(),
          Get.find(),
          Get.find(),
          Get.find(),
          Get.find(),
        ),
        permanent: true);

    Get.put<ICommonRepository>(
      CommonRepository(Get.find(), Get.find()),
      permanent: true,
    );

    Get.put<IManageAddressRepository>(
      ManageAddressRepository(Get.find(), Get.find()),
      permanent: true,
    );
  }
}
