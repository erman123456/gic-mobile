import 'package:flutter_test/flutter_test.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:get/get.dart';

void main() {
  group("Validate Email & Password", () {
    test("validate email", () {
      expect(FormUtils.emailValidation(''), 'form.error.emailEmpty'.tr);
    });
    test("validate passoword", () {
      expect(FormUtils.passwordValidation(''), 'form.error.passwordEmpty'.tr);
    });
  });
}
