import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pay_buttons/pay_buttons.dart';
import 'package:pay_buttons_example/main.dart';

void main() {
  testWidgets('CatalogHomePage renders active buttons', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const PayButtonsExampleApp());

    expect(find.text('Pay Buttons Component Catalog'), findsOneWidget);
    expect(find.text('PayPal & Pay Later'), findsOneWidget);
    expect(find.text('Klarna'), findsOneWidget);
    expect(find.text('Afterpay / Clearpay'), findsOneWidget);
    expect(find.text('Default Payment Buttons'), findsOneWidget);
    expect(find.text('Customize Payment Buttons'), findsOneWidget);
    expect(find.byType(PayPalButton), findsOneWidget);
    expect(find.byType(KlarnaButton), findsOneWidget);
    expect(find.byType(WeroButton), findsOneWidget);
    expect(find.byType(VippsButton), findsOneWidget);

    final previewButtons = tester.widgetList<PayButton>(
      find.byWidgetPredicate((widget) => widget is PayButton),
    );
    expect(previewButtons, hasLength(18));
    for (final button in previewButtons) {
      expect(button.shape, PayButtonShape.pill);
    }
  });
}
