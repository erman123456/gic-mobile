import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class KeyboardDecimalInput extends StatelessWidget {
  final TextEditingController? controller;
  final bool disableInput;

  const KeyboardDecimalInput({
    Key? key,
    this.controller,
    this.disableInput = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutGrid(
      gridFit: GridFit.expand,
      columnSizes: const [auto, auto, auto],
      rowSizes: [48.px, 48.px, 48.px, 48.px, 82.px],
      children: [
        _buildButton(label: '1'),
        _buildButton(label: '2'),
        _buildButton(label: '3'),
        _buildButton(label: '4'),
        _buildButton(label: '5'),
        _buildButton(label: '6'),
        _buildButton(label: '7'),
        _buildButton(label: '8'),
        _buildButton(label: '9'),
        _buildButton(label: '.'),
        _buildButton(label: '0'),
        _buildButton(
          child: Icon(
            Icons.backspace_outlined,
            color: Colors.black,
            size: 14.sp,
          ),
          onTap: () =>
              controller?.text = deleteLastChar(controller?.text ?? ''),
          onLongPress: () => controller?.text = '',
        ),
        GridPlacement(
          columnSpan: 3,
          rowStart: 4,
          child: DefaultSubmitButton(
            label: 'Set'.tr,
            onTap: () => (Get.isBottomSheetOpen ?? false) ? Get.back() : null,
          ).alignment(Alignment.bottomCenter),
        ),
      ],
    );
  }

  Widget _buildButton({
    String label = '',
    Widget? child,
    VoidCallback? onTap,
    VoidCallback? onLongPress,
  }) {
    if (label != '') {
      return Text(
        label,
        style: GicTextStyle.body2.copyWith(fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ).center().ripple().gestures(
            onTap: disableInput ? null : (onTap ?? () => _input(label)),
            onLongPress: onLongPress,
          );
    }

    return Styled.widget(child: child).center().ripple().gestures(
          onTap: disableInput ? null : onTap,
          onLongPress: onLongPress,
        );
  }

  void _input(String text) {
    final controllerText = controller?.text ?? '';

    // biar enggak 2 kali decimal-nya
    if (controllerText.contains('.')) {
      if (text == '.') {
        return;
      }

      if (controllerText.split('.').last.length >= 8) {
        return;
      }
    }

    controller?.text += text;
  }

  String deleteLastChar(String text) {
    return text.isEmpty ? '' : text.substring(0, text.length - 1);
  }
}
