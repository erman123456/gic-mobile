import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';

class OauthButton extends StatelessWidget {
  final String label;
  final Widget icon;
  final VoidCallback? onTap;
  final Color color;
  final Color textColor;
  final Color? borderColor;
  final Color? splashColor;

  const OauthButton({
    Key? key,
    required this.label,
    required this.icon,
    required this.color,
    required this.textColor,
    required this.onTap,
    this.borderColor,
    this.splashColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        side: borderColor != null ? BorderSide(color: borderColor!) : null,
        padding: const EdgeInsets.all(8),
        foregroundColor: splashColor,
      ),
      child: Row(
        children: [
          icon,
          Expanded(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: GicTextStyle.h6.copyWith(
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
