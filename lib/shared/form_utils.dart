import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/shared/internal_package/easy_mask/src/text_input_mask.dart';

class FormUtils {
  FormUtils._();

  static String? emailValidation(String? value) {
    if (value == null || value == '') {
      return 'form.error.emailEmpty'.tr;
    }

    if (!GetUtils.isEmail(value)) {
      return 'form.error.emailNotValid'.tr;
    }

    return null;
  }

  static String? phoneValidation(String? value) {
    if (value == null || value == '') {
      return 'form.error.phoneEmpty'.tr;
    }

    if (value.length >= 17 ||
        value.length <= 7 ||
        !hasMatch(value, r'^[+]*[(]{0,1}[0-9]{1,4}[)]{0,1}[-\s\./0-9]*$')) {
      return 'form.error.phoneNotValid'.tr;
    }

    // if (!GetUtils.isPhoneNumber(value ?? '')) {}

    return null;
  }

  static bool hasMatch(String? value, String pattern) {
    return (value == null) ? false : RegExp(pattern).hasMatch(value);
  }

  static String? referralValidation(String? value) {
    if (!GetUtils.isEmail(value ?? '')) {
      return 'form.error.referralNotValid'.tr;
    }

    return null;
  }

  static String? passwordValidation(
    String? value, {
    int minLength = 4,
    bool withRegex = false,
  }) {
    if (value == null || value == '') {
      return 'form.error.passwordEmpty'.tr;
    }
    if (withRegex) {
      String upperCase = r'^(?=.*?[A-Z])';
      String lowerCase = r'^(?=.*?[a-z])';
      String numeric = r'^(?=.*?[0-9])';
      // String specialCharacter = r'^(?=.*?[!@#\$&*~])';
      String upperCheck =
          !RegExp(upperCase).hasMatch(value) ? 'upper case,' : '';
      String lowerCheck =
          !RegExp(lowerCase).hasMatch(value) ? 'lower case,' : '';
      String numericCheck = !RegExp(numeric).hasMatch(value) ? 'numeric,' : '';
      // String specialCheck =
      //     !RegExp(specialCharacter).hasMatch(value) ? 'special character' : '';
      if (upperCheck.isNotEmpty ||
              lowerCheck.isNotEmpty ||
              numericCheck.isNotEmpty
          // || specialCheck.isNotEmpty
          ) {
        // return '${"label.passwordRequired".tr} $upperCheck $lowerCheck $numericCheck $specialCheck'
        //     .replaceAll("  ", " ");
        return '${"label.passwordRequired".tr} $upperCheck $lowerCheck $numericCheck'
            .replaceAll("  ", " ");
      }
    }
    if (GetUtils.isLengthLessThan(value, minLength)) {
      return 'form.error.passwordTooShort'.trParams({'length': '$minLength'});
    }

    return null;
  }

  static String? npwpValidation(String? value, {int minLength = 20}) {
    if (value == null || value == '') {
      return 'form.required'.tr;
    }

    if (GetUtils.isLengthLessThan(value, minLength)) {
      return 'legForm.personalData.npwp.notValid'
          .trParams({'length': '$minLength'});
    }

    return null;
  }

  static String? requiredValidation(String? value) {
    if (value == null || value == '') {
      return 'form.required'.tr;
    }

    return null;
  }

  static final idrCurrencyFormatter = TextInputMask(
    mask: '9+,999,999,999,999,999,999,999',
    placeholder: '0',
    maxPlaceHolders: 1,
    reverse: true,
  );

  static final npwpFormatter = TextInputMask(
    mask: '99.999.999.9-999.999',
  );

  static final phoneNumberFormatter = TextInputMask(
    mask: 'P99 9999 9999+',
    placeholder: '812 1234 1234',
  );

  static final phoneNumberIdFormatter = TextInputMask(
    mask: '\\+62 999 9999 9999+',
  );

  static final phoneNumberFullFormatter = TextInputMask(
    mask: '9999 9999 9999+',
  );

  static num removeCurrencyFormatter(String input) =>
      num.parse(input.replaceAll(RegExp(r"[^0-9.]"), ""));

// static final decimalFormatter = RegExInputFormatter.withRegex(
//   '^\$|^(0|([1-9][0-9]{0,}))(\\.[0-9]{0,})?\$',
// );
}

class UpperCaseInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}

class RegExInputFormatter implements TextInputFormatter {
  final RegExp _regExp;

  RegExInputFormatter._(this._regExp);

  factory RegExInputFormatter.withRegex(String regexString) {
    final regex = RegExp(regexString);
    return RegExInputFormatter._(regex);
  }

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final oldValueValid = _isValid(oldValue.text);
    final newValueValid = _isValid(newValue.text);
    if (oldValueValid && !newValueValid) {
      return oldValue;
    }
    return newValue;
  }

  bool _isValid(String value) {
    try {
      final matches = _regExp.allMatches(value);
      for (final Match match in matches) {
        if (match.start == 0 && match.end == value.length) {
          return true;
        }
      }
      return false;
    } catch (e) {
      // Invalid regex
      assert(false, e.toString());
      return true;
    }
  }
}

class AlwaysDisabledFocusNode extends FocusNode {
  @override
  bool get hasFocus => false;
}
