import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:metkart_vendor/main.dart';

void main() {
  testWidgets('Splash screen smoke test', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MetKartVendorApp());
    await tester.pump();
    expect(find.byType(MetKartVendorApp), findsOneWidget);
  });
}
