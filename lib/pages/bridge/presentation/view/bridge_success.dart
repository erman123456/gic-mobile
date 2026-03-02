import 'package:flutter/cupertino.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';

class BridgeSuccess extends StatelessWidget {
  const BridgeSuccess({
    Key? key,
    required this.fromIso,
    required this.toIso,
  }) : super(key: key);

  final String fromIso;
  final String toIso;

  @override
  Widget build(BuildContext context) {
    return TaskSuccessView(
      appBarTitle: 'GIC Bridge',
      iconPath: Assets.panaIllustGictP2p,
      isPngImage: true,
      text1: '${'label.convert'.tr} ${'label.succeed'.tr}',
      text2: 'bridge.successDesc'.trParams({
        'fromIso': fromIso,
        'toIso': toIso,
      }),
      textColor2: GicColors.black2,
      textButton: 'label.goToWallet'.tr,
      onTapButton: () => Utils.getBackToMain(thenToWallet: true),
    );
  }
}
