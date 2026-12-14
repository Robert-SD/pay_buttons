import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pay_buttons_example/app/showcase_theme.dart';
import 'package:pay_buttons_example/catalog/catalog_home_page.dart';
import 'package:pay_buttons_example/pages/european_champions_showcase_page.dart';
import 'package:pay_buttons_example/pages/klarna_showcase_page.dart';
import 'package:pay_buttons_example/pages/latin_america_showcase_page.dart';
import 'package:pay_buttons_example/pages/paypal_showcase_page.dart';

Widget _host(Widget page) =>
    MaterialApp(theme: ShowcaseTheme.light(), home: page);

void _setViewport(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}

void main() {
  testWidgets('showcase sections mount lazily and appear on scroll', (
    WidgetTester tester,
  ) async {
    _setViewport(tester, const Size(1440, 960));
    await tester.pumpWidget(_host(const EuropeanChampionsShowcasePage()));

    expect(find.byType(EuropeanQuickOverviewSection), findsOneWidget);
    expect(find.byType(EuropeanPlaygroundSection), findsOneWidget);
    // Off-screen sections must not be built on the first frame.
    expect(find.byType(EuropeanGallerySection), findsNothing);
    expect(find.byType(EuropeanSizeGallerySection), findsNothing);

    await tester.scrollUntilVisible(
      find.byType(EuropeanGallerySection),
      400,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump();

    expect(find.byType(EuropeanGallerySection), findsOneWidget);
  });

  testWidgets('catalog card pushes the showcase route', (
    WidgetTester tester,
  ) async {
    _setViewport(tester, const Size(900, 1200));
    await tester.pumpWidget(
      MaterialApp(theme: ShowcaseTheme.light(), home: const CatalogHomePage()),
    );

    await tester.scrollUntilVisible(
      find.text('Klarna'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Klarna'));
    await tester.pumpAndSettle();

    expect(find.text('Klarna Buttons Showcase'), findsOneWidget);
    expect(find.byType(KlarnaPlaygroundSection), findsOneWidget);
  });

  testWidgets('playground state changes do not rebuild static galleries', (
    WidgetTester tester,
  ) async {
    _setViewport(tester, const Size(1440, 1400));
    await tester.pumpWidget(_host(const PayPalShowcasePage()));

    final PayPalColorGallerySection gallery = tester
        .widget<PayPalColorGallerySection>(
          find.byType(PayPalColorGallerySection),
        );

    await tester.tap(find.widgetWithText(FilterChip, 'Loading Spinner'));
    await tester.pump();

    expect(
      tester.widget<PayPalColorGallerySection>(
        find.byType(PayPalColorGallerySection),
      ),
      same(gallery),
    );
  });

  testWidgets('champion selection drives the gallery sections', (
    WidgetTester tester,
  ) async {
    _setViewport(tester, const Size(1440, 3000));
    await tester.pumpWidget(_host(const EuropeanChampionsShowcasePage()));

    expect(find.text('Wero Gallery'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'BLIK (Poland)'));
    await tester.pump();

    expect(find.text('BLIK Gallery'), findsOneWidget);
    expect(find.text('Wero Gallery'), findsNothing);
    expect(find.text('BLIK Playground'), findsOneWidget);
  });

  for (final (String name, Widget page) in <(String, Widget)>[
    ('PayPal', const PayPalShowcasePage()),
    ('Klarna', const KlarnaShowcasePage()),
    ('European', const EuropeanChampionsShowcasePage()),
    ('Latin America', const LatinAmericaShowcasePage()),
  ]) {
    testWidgets('$name showcase lays out on desktop and mobile', (
      WidgetTester tester,
    ) async {
      for (final Size size in <Size>[
        const Size(1440, 960),
        const Size(420, 900),
      ]) {
        _setViewport(tester, size);
        await tester.pumpWidget(_host(page));
        await tester.pump(const Duration(milliseconds: 300));
        expect(
          tester.takeException(),
          isNull,
          reason: '$name must lay out without exceptions at $size',
        );
      }
    });
  }
}
