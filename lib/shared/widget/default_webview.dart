import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/stateful_wrapper.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';

class DefaultWebview extends StatelessWidget {
  final String title;
  final String url;
  final bool isJavascriptUnrestricted;
  final WillPopCallback? onWillPop;
  final FutureOr<NavigationDecision> Function(NavigationRequest request)?
  onNavigationRequest;

  late final WebViewController webviewController;
  final showInitialLoading = false.obs;
  final loadingValue = 0.obs;

  DefaultWebview({
    Key? key,
    required this.url,
    this.title = '',
    this.isJavascriptUnrestricted = false,
    this.onWillPop,
    this.onNavigationRequest,
  }) : super(key: key) {
    final javascriptMode = isJavascriptUnrestricted
        ? JavaScriptMode.unrestricted
        : JavaScriptMode.disabled;

    final uri = Uri.tryParse(url);
    assert(uri != null, 'uri not valid');
    if (uri == null) {
      errorSnackbar('url not valid');
      return;
    }

    webviewController = WebViewController()
      ..setJavaScriptMode(javascriptMode)
      ..setNavigationDelegate(NavigationDelegate(
        onNavigationRequest: onNavigationRequest,
        onPageStarted: (_) => showInitialLoading.value = true,
        onProgress: (val) {
          showInitialLoading.value = false;
          loadingValue.value = val;
        },
      ))
      ..loadRequest(uri);
  }

  @override
  Widget build(BuildContext context) {
    return StatefulWrapper(
      onInit: () {},
      onDispose: () {
        showInitialLoading.close();
        loadingValue.close();
      },
      child: WillPopScope(
        onWillPop: onWillPop,
        child: Scaffold(
          appBar: DefaultAppBar(title: title),
          body: Stack(
            children: [
              WebViewWidget(
                controller: webviewController,
              ).safeArea(),
              IgnorePointer(
                child: Obx(
                      () {
                    if (showInitialLoading.isTrue) {
                      return const CircularProgressIndicator()
                          .constrained(width: 24, height: 24)
                          .center()
                          .constrained(
                          width: double.infinity, height: double.infinity)
                          .decorated(color: Colors.black.withOpacity(.5))
                          .opacity(showInitialLoading.isTrue ? 1 : 0);
                    }

                    if (loadingValue.value < 100) {
                      return LinearProgressIndicator(
                        minHeight: 6,
                        value: loadingValue.value / 100,
                        color: GicColors.orange1,
                      );
                    }

                    return const SizedBox();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
