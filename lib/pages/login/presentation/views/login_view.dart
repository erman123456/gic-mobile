import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/firebase_config.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/login/presentation/controllers/login_controllers.dart';
import 'package:gic_mobile/pages/profile/presentation/views/support/setting_html_view.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_webview.dart';
import 'package:gic_mobile/shared/widget/empty_app_bar.dart';
import 'package:gic_mobile/shared/widget/oauth_button.dart';
import 'package:gic_mobile/shared/widget/password_field.dart';
import 'package:styled_widget/styled_widget.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({Key? key}) : super(key: key);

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
          'auth.logIn'.tr.capitalize!,
          style: GicTextStyle.h4.copyWith(color: GicColors.black1),
        ),
        Text(
          'auth.logInSubtitle'.tr,
          style: GicTextStyle.label,
        ).marginOnly(top: 6),
        Form(
          key: controller.formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'form.emailLabel'.tr,
                  hintText: 'form.emailHint'.tr,
                  isDense: true,
                ),
                controller: controller.emailCtrl,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
                validator: (value) => FormUtils.emailValidation(value),
                inputFormatters: [
                  FilteringTextInputFormatter.deny(RegExp('[ ]')),
                ],
              ).marginOnly(top: 16),
              PasswordFormField(
                labelText: 'form.passwordLabel'.tr,
                hint: 'form.passwordHint'.tr,
                controller: controller.passwordCtrl,
                // minLength: AppConfigs.passwordLength,
              ).marginOnly(top: 12),
            ],
          ),
        ),
        TextButton(
          onPressed: () => controller.onForgotPassword(),
          child: Text(
            'auth.forgotPassword'.tr,
            style: GicTextStyle.labelButton,
          ),
        ).alignment(Alignment.centerRight),
        Obx(
          () {
            if (controller.isLoginLoading.value) {
              return ElevatedButton(
                onPressed: null,
                child: const CircularProgressIndicator().height(24).width(24),
              );
            }

            return ElevatedButton(
              onPressed: () => controller.doLoginEmail(),
              child: Text(
                'auth.logIn'.tr.capitalizeFirst!,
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
            text: '${'auth.noAccount'.tr} ',
            style: GicTextStyle.label.copyWith(color: GicColors.black),
            children: [
              TextSpan(
                text: 'auth.signUp'.tr,
                style: GicTextStyle.labelButton,
                recognizer: TapGestureRecognizer()
                  ..onTap = () => Get.offAndToNamed(Routes.register),
              ),
            ],
          ),
        ).alignment(Alignment.center).marginOnly(bottom: 16),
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
          const TextSpan(text: '\n'),
          TextSpan(text: 'auth.termsSection3'.tr),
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
          onTap: () => controller.doLoginWithFb(),
        ),
        OauthButton(
          label: 'auth.continueWithGoogle'.tr,
          icon: SvgPicture.asset(Assets.googleG),
          color: GicColors.white,
          textColor: GicColors.black2,
          borderColor: GicColors.black5,
          splashColor: GicColors.orange1,
          onTap: () => controller.doLoginWithGoogle(),
        ),
        Visibility(
          visible: Platform.isIOS,
          child: OauthButton(
            label: 'auth.continueWith'.trParams({'provider': 'Apple'}),
            icon: SvgPicture.asset(Assets.appleLogo),
            color: Colors.black,
            textColor: Colors.white,
            borderColor: Colors.black,
            splashColor: Colors.white,
            onTap: () => controller.doLoginWithGoogle(),
          ),
        ),
      ],
    );
  }
}
