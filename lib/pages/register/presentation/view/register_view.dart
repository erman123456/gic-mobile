import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/firebase_config.dart';
import 'package:gic_mobile/constants/app_configs.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/profile/presentation/views/support/setting_html_view.dart';
import 'package:gic_mobile/pages/register/presentation/controllers/register_controller.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/default_webview.dart';
import 'package:gic_mobile/shared/widget/empty_app_bar.dart';
import 'package:gic_mobile/shared/widget/oauth_button.dart';
import 'package:gic_mobile/shared/widget/password_field.dart';
import 'package:gic_mobile/shared/widget/searchable_select.dart';
import 'package:styled_widget/styled_widget.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const EmptyAppBar(),
      body: SingleChildScrollView(
        child: _buildBody().marginSymmetric(horizontal: 16),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'auth.signUp'.tr.capitalize!,
          style: GicTextStyle.h4.copyWith(color: GicColors.black1),
        ),
        Text(
          'auth.signUpSubtitle'.tr,
          style: GicTextStyle.label,
        ).marginOnly(top: 6),
        Form(
          key: controller.formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Obx(
                () => DefaultTextFormField(
                  isReadOnly: controller.isLoading.value,
                  labelText: 'form.emailLabel'.tr,
                  hintText: 'form.emailHint'.tr,
                  showAsterisk: false,
                  errorText: controller.emailErrMsg.value,
                  controller: controller.emailCtrl,
                  inputType: TextInputType.emailAddress,
                  autocorrect: false,
                  onChanged: (value) => controller.emailErrMsg.value = null,
                  validator: (value) => FormUtils.emailValidation(value),
                  inputFormatters: [
                    FilteringTextInputFormatter.deny(RegExp('[ ]')),
                  ],
                ),
              ).marginOnly(top: 16),
              Obx(() {
                final searchSelect = SearchableSelect<String>(
                  titleText: 'auth.signUp.codeArea'.tr,
                  activeItem: controller.phoneArea.value,
                  items: controller.phoneAreaList,
                  btnSelectText: 'btnSelect'.tr,
                  onResult: (res) => controller.phoneArea.value = res,
                );

                return DefaultTextFormField(
                  isReadOnly: controller.isLoading.value,
                  labelText: 'form.phoneLabel'.tr,
                  hintText: 'form.phoneHint'.tr,
                  controller: controller.phoneNumberCtrl,
                  errorText: controller.phoneErrMsg.value,
                  showAsterisk: false,
                  onChanged: (_) => controller.phoneErrMsg.value = null,
                  validator: (value) => FormUtils.phoneValidation(value),
                  inputType: TextInputType.phone,
                  inputFormatters: [FormUtils.phoneNumberFormatter],
                  prefix: Text(
                    controller.phoneArea.value.value1,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  )
                      .padding(right: 8)
                      .gestures(onTap: () => Get.to(() => searchSelect)),
                );
              }).marginOnly(top: 16),
              PasswordFormField(
                labelText: 'form.passwordLabel'.tr,
                hint: 'form.passwordHint'.tr,
                controller: controller.passwordCtrl,
                minLength: AppConfigs.passwordLength,
                withRegex: true,
              ).marginOnly(top: 12),
              const SizedBox(height: 5),
              // hidden sementara mana tau di-pake
              // Obx(() => RichText(
              //       textAlign: TextAlign.right,
              //       text: TextSpan(
              //         text: controller.recommendationPassword.value,
              //         style:
              //             GicTextStyle.label.copyWith(color: GicColors.black),
              //         children: [
              //           TextSpan(
              //             text: ' ${'label.useStrongPassword'.tr}',
              //             style: GicTextStyle.labelButton,
              //           ),
              //         ],
              //       ),
              //     )
              //         .padding(all: 6)
              //         .width(double.infinity)
              //         .backgroundColor(GicColors.green.withOpacity(.3))
              //         .ripple()
              //         .clipRRect(all: 8)).gestures(
              //   onTap: () => controller.onTapGeneratePassword(),
              // ),
              Obx(
                () => DefaultTextFormField(
                  isReadOnly: controller.isLoading.value,
                  labelText: 'form.referralLabel'.tr,
                  controller: controller.referralEmailCtrl,
                  errorText: controller.referralErrMsg.value,
                  isRequired: false,
                  onChanged: (_) => controller.referralErrMsg.value = null,
                ),
              ).marginOnly(top: 16),
            ],
          ),
        ),
        Obx(
          () {
            if (controller.isLoading.value) {
              return ElevatedButton(
                onPressed: null,
                child: const CircularProgressIndicator().height(24).width(24),
              );
            }

            return ElevatedButton(
              onPressed: () => controller.doRegister(),
              child: Text(
                'auth.signUp'.tr.capitalizeFirst!,
                style: GicTextStyle.h5.copyWith(color: Colors.white),
              ),
            );
          },
        ).width(double.infinity).marginOnly(top: 16),
        Visibility(
          visible: Platform.isAndroid && FirebaseConfig.isFirebaseInitialized(),
          child: [
            _buildDivider(),
            _buildSignInOauth(),
          ].toColumn(),
        ),
        _buildTnC(),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: 'reg.haveAccount'.tr,
            style: GicTextStyle.label.copyWith(color: GicColors.black),
            children: [
              TextSpan(
                text: ' ${'auth.logIn'.tr}',
                style: GicTextStyle.labelButton,
                recognizer: TapGestureRecognizer()
                  ..onTap = () => controller.doLogin(),
              ),
            ],
          ),
        ).alignment(Alignment.center).marginOnly(bottom: 10),
      ],
    );
  }

  Widget _buildTnC() {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: 'auth.termsSection1'.tr,
        style: GicTextStyle.label,
        children: [
          TextSpan(
            text: 'auth.termsSection2'.tr,
            style: GicTextStyle.labelButton,
            recognizer: TapGestureRecognizer()
              ..onTap = () => Get.to(
                    () => DefaultWebview(
                      url: controller.tnc.value,
                      title: 'auth.termsSection2'.tr,
                    ),
                  ),
          ),
          TextSpan(text: ' ${'auth.termsSection3'.tr}'),
          TextSpan(
            text: 'auth.termsSection4'.tr,
            style: GicTextStyle.labelButton,
            recognizer: TapGestureRecognizer()
              ..onTap = () => Get.to(
                    SettingHtmlView(
                        title: 'profile.support.privacy'.tr,
                        htmlData: controller.privacyPolicy.value),
                  ),
          ),
        ],
      ),
    ).alignment(Alignment.center).padding(bottom: 48, top: 16);
  }

  Widget _buildDivider() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        const Expanded(child: Divider(color: GicColors.black5)),
        Text(
          'auth.sosMedDivider'.tr,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ).paddingSymmetric(horizontal: 19),
        const Expanded(child: Divider(color: GicColors.black5)),
      ],
    ).marginSymmetric(vertical: 16);
  }

  Widget _buildSignInOauth() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OauthButton(
          label: 'auth.continueWithFb'.tr,
          icon: SvgPicture.asset(Assets.fbWhite),
          color: GicColors.productFb,
          textColor: GicColors.white,
          onTap: () => controller.doGetFbAccessToken(),
        ),
        OauthButton(
          label: 'auth.continueWithGoogle'.tr,
          icon: SvgPicture.asset(Assets.googleG),
          color: GicColors.white,
          textColor: GicColors.black2,
          borderColor: GicColors.black5,
          splashColor: GicColors.orange1,
          onTap: () => controller.doGetGoogleAccessToken(),
        ),
      ],
    );
  }
}
