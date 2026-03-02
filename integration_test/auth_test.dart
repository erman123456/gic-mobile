import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter/material.dart';

import 'package:gic_mobile/main.dart' as app;

import 'utils.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('login test', () {
    testWidgets(
      'Login with Email Test',
      (tester) async {
        app.main();
        await tester.pumpAndSettle();

        final binding =
            IntegrationTestWidgetsFlutterBinding.ensureInitialized();
        binding.framePolicy =
            LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

        await Utils.delay(seconds: 10);

        await tester.tap(find.byKey(const ValueKey('btnSkip')));
        await tester.pumpAndSettle();

        await binding.convertFlutterSurfaceToImage();

        expect(find.byKey(const ValueKey('btnSkip')), findsNothing);

        await tester.tap(find.byKey(const ValueKey('btnStart')));
        await tester.pumpAndSettle();
        //--- Go To Home

        await tester.tap(find.text('Skip'));
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Account'));
        await tester.pumpAndSettle();

        expect(find.text('Login'), findsNWidgets(2));
      },
    );
  });
}
