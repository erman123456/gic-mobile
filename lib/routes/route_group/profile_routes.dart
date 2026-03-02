import 'package:get/get.dart';
import 'package:gic_mobile/pages/pin/bindings/pin_configure_binding.dart';
import 'package:gic_mobile/pages/pin/presentation/views/pin_set_view.dart';
import 'package:gic_mobile/pages/pin/presentation/views/pin_status_view.dart';
import 'package:gic_mobile/pages/profile/bindings/add_edit_address_binding.dart';
import 'package:gic_mobile/pages/profile/bindings/delete_account_binding.dart';
import 'package:gic_mobile/pages/profile/bindings/manage_address_binding.dart';
import 'package:gic_mobile/pages/profile/bindings/profile_binding.dart';
import 'package:gic_mobile/pages/profile/bindings/profile_community_binding.dart';
import 'package:gic_mobile/pages/profile/bindings/profile_personal_binding.dart';
import 'package:gic_mobile/pages/profile/bindings/profile_security_binding.dart';
import 'package:gic_mobile/pages/profile/bindings/profile_setting_binding.dart';
import 'package:gic_mobile/pages/profile/bindings/profile_setting_sosmed_binding.dart';
import 'package:gic_mobile/pages/profile/bindings/profile_support_binding.dart';
import 'package:gic_mobile/pages/profile/presentation/views/community/profile_community.dart';
import 'package:gic_mobile/pages/profile/presentation/views/manage_address/add_edit_address_view.dart';
import 'package:gic_mobile/pages/profile/presentation/views/manage_address/manage_address_view.dart';
import 'package:gic_mobile/pages/profile/presentation/views/personal/profile_personal_view.dart';
import 'package:gic_mobile/pages/profile/presentation/views/security/delete_account/delete_account_info_view.dart';
import 'package:gic_mobile/pages/profile/presentation/views/security/device/device_view.dart';
import 'package:gic_mobile/pages/profile/presentation/views/security/password/change_password.dart';
import 'package:gic_mobile/pages/profile/presentation/views/security/profile_security.dart';
import 'package:gic_mobile/pages/profile/presentation/views/settings/bank_account/form_add_bank_account.dart';
import 'package:gic_mobile/pages/profile/presentation/views/settings/bank_account/form_edit_bank_account.dart';
import 'package:gic_mobile/pages/profile/presentation/views/settings/currency/currency.dart';
import 'package:gic_mobile/pages/profile/presentation/views/settings/language/language.dart';
import 'package:gic_mobile/pages/profile/presentation/views/settings/bank_account/list_bank_account.dart';
import 'package:gic_mobile/pages/profile/presentation/views/settings/profile_setting.dart';
import 'package:gic_mobile/pages/profile/presentation/views/settings/push_notification/push_notification.dart';
import 'package:gic_mobile/pages/profile/presentation/views/settings/sosmed_link/sosmed_link_view.dart';
import 'package:gic_mobile/pages/profile/presentation/views/support/profile_support_view.dart';
import 'package:gic_mobile/pages/profile/presentation/views/profile_view.dart';

class ProfileRoutes {
  const ProfileRoutes._();

  static String argId = 'argId';

  static int getId() => Get.arguments?[argId] ?? -1;

  static const profile = "/profile";

  static const _manageAddress = "/manage-address";
  static const _add = "/add";
  static const _edit = "/edit";

  static const _profilePersonal = "/profile-personal";
  static const _profileSetting = "/profile-setting";
  static const _profileSecurity = "/profile-security";
  static const _profileSupport = "/profile-support";
  static const _profileCommunity = "/profile-community";

  static const __listSettingAccount = "/list-setting-account";
  static const __formAddBankAccount = "/form-add-bank-account";
  static const __formEditBankAccount = "/form-edit-bank-account";
  static const __sosmedLink = "/sosmed-link";
  static const __pushNotification = "/push-notification";
  static const __language = "/language";
  static const __currency = "/currency";
  static const __statusPin = "/status-pin";
  static const __setPin = "/set-pin";
  static const __device = "/device";
  static const __changePassword = "/change-password";
  static const __deleteAccount = "/delete-account";

  static Future<dynamic> goToProfile() async {
    return Get.toNamed(profile);
  }

  static Future<dynamic> goToManageAddress() async {
    return Get.toNamed(profile + _manageAddress);
  }

  static Future<dynamic> goToAddAddress() async {
    return Get.toNamed(profile + _manageAddress + _add);
  }

  static Future<dynamic> goToEditAddress(int id) async {
    return Get.toNamed(
      profile + _manageAddress + _edit,
      arguments: {
        argId: id,
      },
    );
  }

  static Future<dynamic> goToProfilePersonal() async {
    return Get.toNamed(profile + _profilePersonal);
  }

  static Future<dynamic> goToProfileSetting() async {
    return Get.toNamed(profile + _profileSetting);
  }

  static Future<dynamic> goToListSettingAccount() async {
    return Get.toNamed(profile + _profileSetting + __listSettingAccount);
  }

  static Future<dynamic> goToFormAddBankAccount() async {
    return Get.toNamed(
        profile + _profileSetting + __listSettingAccount + __formAddBankAccount);
  }

  static Future<dynamic> goToFormEditAccount() async {
    return Get.toNamed(
        profile + _profileSetting + __listSettingAccount + __formEditBankAccount);
  }

  static Future<dynamic> goToSosMedLink() async {
    return Get.toNamed(profile + _profileSetting + __sosmedLink);
  }

  static Future<dynamic> goToPushNotification() async {
    return Get.toNamed(profile + _profileSetting + __pushNotification);
  }

  static Future<dynamic> goToLanguage() async {
    return Get.toNamed(profile + _profileSetting + __language);
  }

  static Future<dynamic> goToCurrency() async {
    return Get.toNamed(profile + _profileSetting + __currency);
  }

  static Future<dynamic> goToProfileSecurity() async {
    return Get.toNamed(profile + _profileSecurity);
  }

  static Future<dynamic> goToStatusPin() async {
    return Get.toNamed(profile + _profileSecurity + __statusPin);
  }

  static Future<dynamic> goToSet() async {
    return Get.toNamed(profile + _profileSecurity + __statusPin + __setPin);
  }

  static Future<dynamic> goToDevice() async {
    return Get.toNamed(profile + _profileSecurity + __device);
  }

  static Future<dynamic> goToChangePassword() async {
    return Get.toNamed(profile + _profileSecurity + __changePassword);
  }

  static Future<dynamic> goToProfileSupport() async {
    return Get.toNamed(profile + _profileSupport);
  }

  static Future<dynamic> goToProfileCommunity() async {
    return Get.toNamed(profile + _profileCommunity);
  }

  static Future<dynamic> goToDeleteAccount() async {
    return Get.toNamed(profile + _profileSecurity + __deleteAccount);
  }

  static GetPage getPage() {
    return GetPage(
      name: profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
      children: [
        GetPage(
          name: _profilePersonal,
          page: () => const ProfilePersonalView(),
          binding: ProfilePersonalBinding(),
        ),
        GetPage(
          name: _manageAddress,
          page: () => const ManageAddressView(),
          binding: ManageAddressBinding(),
          children: [
            GetPage(
              name: _add,
              page: () => const AddEditAddressView(),
              binding: AddEditAddressBinding(),
            ),
            GetPage(
              name: _edit,
              page: () => const AddEditAddressView(),
              binding: AddEditAddressBinding(),
            ),
          ],
        ),
        GetPage(
          name: _profileSetting,
          page: () => const ProfileSetting(),
          binding: ProfileSettingBinding(),
          children: [
            GetPage(
              name: __listSettingAccount,
              page: () => const ListBankAccount(),
              binding: BankAccountBinding(),
              children: [
                GetPage(
                  name: __formAddBankAccount,
                  page: () => const FormAddBankAccount(),
                  bindings: [
                    ProfileBinding(),
                    BankAccountBinding(),
                    ProfileSettingBinding(),
                  ],
                ),
                GetPage(
                  name: __formEditBankAccount,
                  page: () => const FormEditBankAccount(),
                ),
              ],
            ),
            GetPage(
              name: __sosmedLink,
              page: () => const SosmedLinkView(),
              binding: ProfileSettingSosmedBinding(),
            ),
            GetPage(
              name: __pushNotification,
              page: () => const PushNotification(),
            ),
            GetPage(
              name: __language,
              page: () => const ChangeLanguage(),
            ),
            GetPage(
              name: __currency,
              page: () => const Currency(),
            ),
          ],
        ),
        GetPage(
          name: _profileSecurity,
          page: () => const ProfileSecurity(),
          binding: ProfileSecurityBinding(),
          children: [
            GetPage(
              name: __statusPin,
              page: () => const PinStatusView(),
              binding: PinConfigureBinding(),
              children: [
                GetPage(
                  name: __setPin,
                  page: () => const PinSetView(),
                ),
              ],
              // children: [
              //   GetPage(
              //     name: Routes.updatePin,
              //     page: () => UpdatePin(),
              //   ),
              //   GetPage(
              //     name: Routes.confirmPin,
              //     page: () => ConfirmPin(),
              //   ),
              // ],
            ),
            GetPage(
              name: __device,
              page: () => const DeviceView(),
              binding: ProfileDeviceBinding()
            ),
            GetPage(
              name: __changePassword,
              page: () => const ChangePassword(),
              binding: ProfilePasswordBinding()
            ),
            GetPage(
              name: __deleteAccount,
              page: () => const DeleteAccountInfoView(),
              binding: DeleteAccountBinding(),
            )
          ],
        ),
        GetPage(
          name: _profileSupport,
          page: () => const ProfileSupportView(),
          binding: ProfileSupportBinding(),
        ),
        GetPage(
          name: _profileCommunity,
          page: () => const ProfileCommunity(),
          binding: ProfileCommunityBinding(),
        ),
      ],
    );
  }
}
