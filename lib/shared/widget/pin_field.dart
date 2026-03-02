import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class PinField extends StatelessWidget {
  final PinCodeFieldShape shape;
  final Color selectedColor;
  final Color inactiveColor;
  final Color activeColor;
  final int length;
  final TextEditingController controllerName;
  final void Function(String)? onChanged;
  final void Function(String)? onComplete;
  final bool isObscure;
  final bool autoDismissKeyboard;
  final bool autoDisposeControllers;
  final bool autoFocus;
  final bool enabled;
  final FocusNode? focusNode;

  const PinField({
    Key? key,
    required this.controllerName,
    this.selectedColor = GicColors.orange1,
    this.inactiveColor = GicColors.black,
    this.activeColor = GicColors.white,
    this.length = 6,
    this.onChanged,
    this.onComplete,
    this.isObscure = true,
    this.autoFocus = true,
    this.autoDisposeControllers = true,
    this.autoDismissKeyboard = true,
    this.enabled = true,
    this.focusNode,
    this.shape = PinCodeFieldShape.underline,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      enabled: enabled,
      appContext: context,
      autoDisposeControllers: autoDisposeControllers,
      pinTheme: PinTheme(
        shape: shape,
        selectedColor: selectedColor,
        inactiveColor: inactiveColor,
        activeColor: activeColor,
      ),
      length: length,
      autoFocus: autoFocus,
      focusNode: focusNode,
      autoDismissKeyboard: autoDismissKeyboard,
      controller: controllerName,
      keyboardType: TextInputType.number,
      obscureText: isObscure,
      animationType: AnimationType.scale,
      animationDuration: const Duration(milliseconds: 300),
      onCompleted: onComplete,
      onChanged: (pin) => onChanged?.call(pin),
    );
  }
}
