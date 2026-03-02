/// source: https://github.com/prongbang/pin_keyboard

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';

class PinKeyboard extends StatefulWidget {
  final double space;
  final int length;
  final double maxWidth;
  final void Function(String)? onChange;
  final void Function(String)? onConfirm;
  final VoidCallback? onBiometric;
  final bool enableBiometric;
  final Widget? iconBiometric;
  final Widget? iconBackspace;
  final Color? iconBackspaceColor;
  final Color? iconBiometricColor;
  final Color? textColor;
  final double fontSize;
  final FontWeight fontWeight;
  final bool isInputDisabled;

  const PinKeyboard({
    Key? key,
    this.space = 63,
    required this.length,
    required this.onChange,
    this.onConfirm,
    this.onBiometric,
    this.enableBiometric = false,
    this.iconBiometric,
    this.maxWidth = 350,
    this.iconBackspaceColor,
    this.iconBiometricColor,
    this.textColor,
    this.fontSize = 30,
    this.fontWeight = FontWeight.bold,
    this.iconBackspace,
    this.isInputDisabled = false,
  }) : super(key: key);

  @override
  PinKeyboardState createState() => PinKeyboardState();
}

class PinKeyboardState extends State<PinKeyboard> {
  static const activeColors = Color(0xff6f6f6f);
  String _pinCode = "";

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: widget.maxWidth,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _createNumber("1", _handleTabNumber),
              const Spacer(),
              _createNumber("2", _handleTabNumber),
              const Spacer(),
              _createNumber("3", _handleTabNumber),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _createNumber("4", _handleTabNumber),
              const Spacer(),
              _createNumber("5", _handleTabNumber),
              const Spacer(),
              _createNumber("6", _handleTabNumber),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _createNumber("7", _handleTabNumber),
              const Spacer(),
              _createNumber("8", _handleTabNumber),
              const Spacer(),
              _createNumber("9", _handleTabNumber),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _createBiometricIcon(),
              const Spacer(),
              _createNumber("0", _handleTabNumber),
              const Spacer(),
              _createBackspaceIcon(),
            ],
          ),
        ],
      ),
    );
  }

  _createNumber(String number, void Function(String) onPress) {
    return Opacity(
      opacity: widget.isInputDisabled ? .5 : 1,
      child: InkWell(
        customBorder: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(widget.space),
        ),
        onTap: widget.isInputDisabled
            ? null
            : () {
                onPress(number);
              },
        child: SizedBox(
          height: widget.space,
          width: widget.space,
          child: Center(
            child: Text(
              number,
              style: TextStyle(
                fontSize: widget.fontSize,
                color: widget.textColor ?? activeColors,
                fontWeight: widget.fontWeight,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _createImage(Widget icon, void Function() onPress) => InkWell(
        customBorder: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(widget.space),
        ),
        child: SizedBox(
          height: widget.space,
          width: widget.space,
          child: Center(child: icon),
        ),
        onTap: () {
          onPress();
        },
      );

  void _handleTabNumber(String number) {
    if (!widget.isInputDisabled) {
      if (_pinCode.length < widget.length) {
        _pinCode += number;
        if (widget.onChange != null) {
          widget.onChange!(_pinCode);
        }
        if (_pinCode.length == widget.length) {
          if (widget.onConfirm != null) {
            widget.onConfirm!(_pinCode);
          }
          _pinCode = "";
        }
      }
    }
  }

  void _handleTabBiometric() {
    if (widget.onBiometric != null) {
      widget.onBiometric!();
    }
  }

  void _handleTabBackspace() {
    if (_pinCode.isNotEmpty) {
      _pinCode = _pinCode.substring(0, _pinCode.length - 1);
      if (widget.onChange != null) {
        widget.onChange!(_pinCode);
      }
    }
  }

  Widget _createBiometricIcon() {
    if (widget.enableBiometric) {
      return _createImage(
        widget.iconBiometric ??
            SvgPicture.asset(
              Assets.biometric,
              colorFilter: ColorFilter.mode(
                widget.iconBiometricColor ?? activeColors,
                BlendMode.srcIn,
              ),
            ),
        _handleTabBiometric,
      );
    } else {
      return SizedBox(
        height: widget.space,
        width: widget.space,
      );
    }
  }

  Widget _createBackspaceIcon() => _createImage(
        widget.iconBackspace ??
            SvgPicture.asset(
              Assets.backspace,
              colorFilter: ColorFilter.mode(
                widget.iconBackspaceColor ?? activeColors,
                BlendMode.srcIn,
              ),
            ),
        _handleTabBackspace,
      );
}
