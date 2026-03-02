import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:styled_widget/styled_widget.dart';

class BottomSheetIndicator extends StatelessWidget {
  const BottomSheetIndicator({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: 4.r, width: 30.r)
        .decorated(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(4.r),
        )
        .alignment(Alignment.topCenter)
        .padding(top: 4.h, bottom: 8.h);
  }
}
