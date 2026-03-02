import 'package:flutter/material.dart';
import 'package:gic_mobile/shared/form_utils.dart';

import 'utils.dart';

class AmountTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String? labelText;
  final String? helperText;
  final String? errorText;
  final Widget? suffixIcon;

  const AmountTextFormField({
    Key? key,
    required this.controller,
    this.labelText,
    this.helperText,
    this.errorText,
    this.suffixIcon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      readOnly: true,
      enableInteractiveSelection: false,
      focusNode: AlwaysDisabledFocusNode(),
      onTap: () => openInputCurrencyKeyboard(controller: controller),
      autofocus: false,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: '0',
        floatingLabelBehavior: FloatingLabelBehavior.always,
        helperText: helperText,
        errorText: errorText,
        suffixIcon: suffixIcon,
      ),
    );
  }
}
