import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/splash/presentation/controllers/splash_controller.dart';
import 'package:styled_widget/styled_widget.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Styled.widget(child: SvgPicture.asset(Assets.splashIcon)).center(),
          Styled.widget(child: SvgPicture.asset(Assets.splashTagline))
              .alignment(Alignment.bottomCenter)
              .marginOnly(bottom: 32),
        ],
      ),
    );
  }
}
