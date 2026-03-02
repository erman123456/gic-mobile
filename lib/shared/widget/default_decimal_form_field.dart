import 'dart:math' show max;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class DefaultDecimalFormField extends StatelessWidget {
  final double minValue;
  final double? maxValue;

  final String? initialValue;
  final TextEditingController? controller;

  final String? labelText;
  final String? hintText;
  final TextStyle? hintStyle;
  final String? errorText;
  final int? maxLength;
  final bool isLabelAsHint;
  final bool isReadOnly;
  final bool isRequired;
  final bool showAsterisk;
  final bool autofocus;
  final VoidCallback? onTap;
  final String? Function(String?)? validator;
  final Widget? prefix;
  final String? prefixText;
  final Widget? suffix;
  final Widget? suffixIcon;
  final String? suffixText;
  final VoidCallback? suffixOnTap;
  final BoxConstraints? suffixIconConstraints;
  final String? helperText;
  final TextStyle? helperStyle;
  final int helperMaxLines;
  final String? counterText;
  final int minLines;
  final int maxLines;
  final TextInputType inputType;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final TextCapitalization textCapitalization;

  const DefaultDecimalFormField({
    Key? key,
    required this.minValue,
    this.controller,
    this.initialValue,
    this.maxValue,
    this.labelText,
    this.hintText,
    this.hintStyle,
    this.errorText,
    this.maxLength,
    this.isLabelAsHint = false,
    this.isReadOnly = false,
    this.isRequired = true,
    this.onTap,
    this.validator,
    this.prefix,
    this.prefixText,
    this.suffix,
    this.suffixIcon,
    this.suffixText,
    this.suffixIconConstraints,
    this.helperText,
    this.helperStyle,
    this.helperMaxLines = 1,
    this.counterText,
    this.minLines = 1,
    this.maxLines = 1,
    this.inputType = TextInputType.text,
    this.inputFormatters,
    this.onChanged,
    this.showAsterisk = true,
    this.autofocus = false,
    this.textCapitalization = TextCapitalization.none,
    this.suffixOnTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final selectedLabel =
        !isReadOnly && isRequired && showAsterisk ? '$labelText *' : labelText;

    final textStyle =
        isReadOnly ? const TextStyle(color: GicColors.black3) : null;

    return Theme(
      data: Theme.of(context).copyWith(
        colorScheme:
            Theme.of(context).colorScheme.copyWith(primary: GicColors.orange1),
      ),
      child: TextFormField(
        initialValue: initialValue,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        controller: controller,
        readOnly: isReadOnly,
        onTap: onTap,
        autofocus: autofocus,
        onChanged: onChanged,
        textCapitalization: textCapitalization,
        inputFormatters: [CommaTextInputFormatter()],
        minLines: minLines,
        maxLines: max(minLines, maxLines),
        validator: (value) {
          if (isRequired && (value == null || value == '')) {
            return 'form.required'.tr;
          }

          if (GetUtils.isLowerThan(
              double.tryParse(value ?? '0') ?? 0, minValue)) {
            return 'Min $minValue';
          }

          if (maxValue != null &&
              GetUtils.isGreaterThan(
                  double.tryParse(value ?? '0') ?? 0, maxValue!)) {
            return 'Max $minValue';
          }

          return null;
        },
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        maxLength: maxLength,
        style: textStyle,
        decoration: InputDecoration(
          labelText: selectedLabel,
          contentPadding: EdgeInsets.zero,
          hintText: hintText,
          hintStyle: hintStyle,
          errorText: errorText,
          prefix: prefix,
          prefixText: prefixText,
          suffix: suffix,
          suffixIcon: suffixIcon,
          suffixText: suffixText,
          suffixIconConstraints: suffixIconConstraints,
          helperText: helperText,
          helperStyle: helperStyle,
          helperMaxLines: helperMaxLines,
          counterText: counterText,
        ),
      ).padding(vertical: 8),
    );
  }
}
