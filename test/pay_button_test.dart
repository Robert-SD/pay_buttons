import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pay_buttons/pay_buttons.dart';
import 'package:vector_graphics/vector_graphics.dart';

import 'test_helpers.dart';

const Color _testBlue = Color(0xFF2196F3);
const Color _testWhite = Color(0xFFFFFFFF);
const Color _testBlack = Color(0xFF000000);
const Color _testPurple = Color(0xFF9C27B0);

class _TestPayButton extends PayButton {
  const _TestPayButton({
    required super.onPressed,
    super.text,
    super.textStyle,
    super.fontFamily,
    super.fontFamilyFallback,
    super.isLoading,
    super.enabled,
    super.brightness,
    super.focusNode,
    super.autofocus,
    super.mouseCursor,
    super.loadingIndicator,
    super.semanticLabel,
  });

  @override
  Widget buildButtonContent(BuildContext context) {
    return const Text('Test Pay');
  }

  @override
  PayButtonColors resolveColors(BuildContext context) {
    return const PayButtonColors(
      backgroundColor: _testBlue,
      progressColor: _testWhite,
    );
  }

  TextStyle testResolveTextStyle({
    required Color textColor,
    required double fontSize,
    required FontWeight fontWeight,
    double letterSpacing = -0.2,
    required List<String> defaultFontFamilyFallback,
  }) {
    return resolveTextStyle(
      textColor: textColor,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      defaultFontFamilyFallback: defaultFontFamilyFallback,
    );
  }
}

class _TestFullPayButton extends PayButton {
  const _TestFullPayButton({
    required super.onPressed,
    super.text,
    super.padding,
    super.variant = PayButtonVariant.responsive,
  });

  @override
  Widget buildMediumContent(BuildContext context) =>
      const SizedBox(width: 24, height: 24);

  @override
  PayButtonColors resolveColors(BuildContext context) {
    return const PayButtonColors(
      backgroundColor: _testBlue,
      progressColor: _testWhite,
    );
  }
}

class _TestCustomDisabledPayButton extends PayButton {
  const _TestCustomDisabledPayButton({
    required super.onPressed,
    super.enabled,
  });

  @override
  Widget buildButtonContent(BuildContext context) => const Text('Custom');

  @override
  PayButtonColors resolveColors(BuildContext context) {
    return const PayButtonColors(
      backgroundColor: _testBlue,
      disabledBackgroundColor: Color(0xFFE2E2E2),
    );
  }
}

enum _TestBrandColor implements BrandColor {
  light(PayButtonColors(backgroundColor: _testWhite, textColor: _testBlack)),
  dark(PayButtonColors(backgroundColor: _testBlack, textColor: _testWhite));

  const _TestBrandColor(this.palette);

  @override
  final PayButtonColors palette;
}

class _TestBrandPayButton extends BrandPayButton<_TestBrandColor> {
  const _TestBrandPayButton({
    required super.onPressed,
    super.color,
    super.brightness,
    super.semanticLabel,
  });

  @override
  _TestBrandColor get defaultLightColor => _TestBrandColor.light;

  @override
  _TestBrandColor get defaultDarkColor => _TestBrandColor.dark;

  @override
  String get defaultSemanticLabel => 'Test Brand';

  @override
  Widget buildButtonContent(BuildContext context) =>
      const Text('Test Brand Content');
}

void main() {
  group('PayButton Base Contract', () {
    testWidgets('renders content and responds to tap when enabled', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        wrapTestApp(
          _TestPayButton(
            onPressed: () => tapped = true,
            semanticLabel: 'Test Pay Button',
          ),
        ),
      );

      expect(find.text('Test Pay'), findsOneWidget);
      expect(find.byType(PayButtonLoadingIndicator), findsNothing);

      await tester.tap(find.byType(_TestPayButton));
      await tester.pumpAndSettle();

      expect(tapped, isTrue);
    });

    testWidgets('does not respond to tap when enabled is false', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        wrapTestApp(
          _TestPayButton(
            onPressed: () => tapped = true,
            enabled: false,
          ),
        ),
      );

      await tester.tap(find.byType(_TestPayButton));
      await tester.pumpAndSettle();

      expect(tapped, isFalse);
    });

    testWidgets(
      'shows PayButtonLoadingIndicator, sets liveRegion, and disables tap when isLoading is true',
      (tester) async {
        var tapped = false;

        await tester.pumpWidget(
          wrapTestApp(
            _TestPayButton(
              onPressed: () => tapped = true,
              isLoading: true,
            ),
          ),
        );

        expect(find.byType(PayButtonLoadingIndicator), findsOneWidget);
        expect(find.text('Test Pay'), findsNothing);

        final outerSemantics = tester.widget<Semantics>(
          find
              .descendant(
                of: find.byType(_TestPayButton),
                matching: find.byType(Semantics),
              )
              .first,
        );
        expect(outerSemantics.properties.liveRegion, isTrue);

        await tester.tap(find.byType(_TestPayButton));
        await tester.pump();

        expect(tapped, isFalse);
      },
    );

    testWidgets('renders custom loadingIndicator when provided', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapTestApp(
          _TestPayButton(
            onPressed: () {},
            isLoading: true,
            loadingIndicator: const Text('Processing...'),
          ),
        ),
      );

      expect(find.text('Processing...'), findsOneWidget);
      expect(find.byType(PayButtonLoadingIndicator), findsNothing);
    });

    testWidgets('supports keyboard focus and Space/Enter activation', (
      tester,
    ) async {
      var activations = 0;
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);

      await tester.pumpWidget(
        wrapTestApp(
          _TestPayButton(
            onPressed: () => activations++,
            focusNode: focusNode,
            autofocus: true,
          ),
        ),
      );
      await tester.pump();

      expect(focusNode.hasFocus, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(activations, 1);

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();
      expect(activations, 2);

      // Verify ButtonActivateIntent (used by Enter/NumpadEnter on Flutter Web).
      final primaryContext = focusNode.context!;
      Actions.invoke(primaryContext, const ButtonActivateIntent());
      await tester.pump();
      expect(activations, 3);
    });

    testWidgets(
        'sets click mouseCursor when interactive and basic when disabled',
        (tester) async {
      await tester.pumpWidget(
        wrapTestApp(_TestPayButton(onPressed: () {})),
      );

      var detector = tester.widget<FocusableActionDetector>(
        find.descendant(
          of: find.byType(_TestPayButton),
          matching: find.byType(FocusableActionDetector),
        ),
      );
      expect(detector.mouseCursor, SystemMouseCursors.click);

      await tester.pumpWidget(
        wrapTestApp(_TestPayButton(onPressed: () {}, enabled: false)),
      );

      detector = tester.widget<FocusableActionDetector>(
        find.descendant(
          of: find.byType(_TestPayButton),
          matching: find.byType(FocusableActionDetector),
        ),
      );
      expect(detector.mouseCursor, SystemMouseCursors.basic);

      await tester.pumpWidget(
        wrapTestApp(
          _TestPayButton(
            onPressed: () {},
            mouseCursor: SystemMouseCursors.grab,
          ),
        ),
      );

      detector = tester.widget<FocusableActionDetector>(
        find.descendant(
          of: find.byType(_TestPayButton),
          matching: find.byType(FocusableActionDetector),
        ),
      );
      expect(detector.mouseCursor, SystemMouseCursors.grab);
    });

    testWidgets(
        'applies default and custom inner padding around button content',
        (tester) async {
      await tester.pumpWidget(
        wrapTestApp(
          _TestFullPayButton(
            text: 'Pay Now',
            variant: PayButtonVariant.full,
            onPressed: () {},
          ),
        ),
      );

      var paddingWidget = tester.widget<Padding>(
        find
            .ancestor(
              of: find.text('Pay Now'),
              matching: find.byType(Padding),
            )
            .first,
      );
      expect(
        paddingWidget.padding,
        const EdgeInsets.symmetric(horizontal: 12.0),
      );

      await tester.pumpWidget(
        wrapTestApp(
          _TestFullPayButton(
            text: 'Pay Now',
            variant: PayButtonVariant.full,
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            onPressed: () {},
          ),
        ),
      );

      paddingWidget = tester.widget<Padding>(
        find
            .ancestor(
              of: find.text('Pay Now'),
              matching: find.byType(Padding),
            )
            .first,
      );
      expect(
        paddingWidget.padding,
        const EdgeInsets.symmetric(horizontal: 24.0),
      );
    });

    testWidgets('renders semantics with label', (tester) async {
      await tester.pumpWidget(
        wrapTestApp(
          _TestPayButton(
            onPressed: () {},
            semanticLabel: 'Custom Semantic Label',
          ),
        ),
      );

      final semantics = tester.getSemantics(find.byType(_TestPayButton));
      expect(semantics.label, contains('Custom Semantic Label'));
      expect(semantics.flagsCollection.isButton, isTrue);
      expect(semantics.flagsCollection.isEnabled.value, 1);
    });

    test('resolveTextStyle merges custom textStyle and font properties', () {
      final button = _TestPayButton(
        onPressed: () {},
        text: 'Checkout',
        textStyle: const TextStyle(letterSpacing: 1.5, color: _testPurple),
        fontFamily: 'MyBrandFont',
        fontFamilyFallback: const ['BackupFont1', 'BackupFont2'],
      );

      final resolved = button.testResolveTextStyle(
        textColor: _testBlack,
        fontSize: 16.0,
        fontWeight: FontWeight.bold,
        defaultFontFamilyFallback: const ['DefaultFallback'],
      );

      expect(resolved.color, _testPurple);
      expect(resolved.fontSize, 16.0);
      expect(resolved.fontWeight, FontWeight.bold);
      expect(resolved.letterSpacing, 1.5);
      expect(resolved.fontFamily, 'MyBrandFont');
      expect(resolved.fontFamilyFallback, ['BackupFont1', 'BackupFont2']);
    });

    test('PayButtonFonts defines valid fallback chains for all providers', () {
      expect(PayButtonFonts.paypal, contains('PayPal Pro'));
      expect(PayButtonFonts.klarna, contains('Klarna Text'));
      expect(PayButtonFonts.afterpay, contains('Youth'));
      expect(PayButtonFonts.twint, contains('Helvetica Neue'));
      expect(PayButtonFonts.ideal, contains('Inter'));
      expect(PayButtonFonts.blik, contains('Lato'));
      expect(PayButtonFonts.bancontact, contains('Gotham'));
      expect(PayButtonFonts.bizum, contains('Omnes'));
      expect(PayButtonFonts.wero, contains('GT Walsheim'));
    });

    testWidgets(
      'buildFullContent renders inside unbounded Row without RenderFlex crash',
      (tester) async {
        await tester.pumpWidget(
          wrapTestApp(
            Row(
              children: [
                _TestFullPayButton(text: 'Pay Now', onPressed: () {}),
              ],
            ),
          ),
        );

        expect(find.text('Pay Now'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'buildFullContent with explicit variant full renders inside unbounded horizontal ListView',
      (tester) async {
        await tester.pumpWidget(
          wrapTestApp(
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _TestFullPayButton(
                    text: 'Pay With Card',
                    variant: PayButtonVariant.full,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        );

        expect(find.text('Pay With Card'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Semantics specifies excludeSemantics: true to avoid double announcement',
      (tester) async {
        await tester.pumpWidget(
          wrapTestApp(
            _TestPayButton(
              onPressed: () {},
              semanticLabel: 'Pay with Test',
            ),
          ),
        );

        final semanticsFinder = find.descendant(
          of: find.byType(_TestPayButton),
          matching: find.byType(Semantics),
        );
        expect(semanticsFinder, findsWidgets);

        final outerSemantics = tester.widget<Semantics>(semanticsFinder.first);
        expect(outerSemantics.properties.label, 'Pay with Test');
        expect(outerSemantics.properties.button, isTrue);
        expect(outerSemantics.properties.enabled, isTrue);
        expect(outerSemantics.excludeSemantics, isTrue);
      },
    );

    testWidgets(
      'disabled button wraps content in 0.38 opacity and uses disabled colors',
      (tester) async {
        await tester.pumpWidget(
          wrapTestApp(
            _TestPayButton(
              onPressed: () {},
              enabled: false,
            ),
          ),
        );

        // Verify Opacity widget with 0.38
        final opacityFinder = find.descendant(
          of: find.byType(_TestPayButton),
          matching: find.byType(Opacity),
        );
        expect(opacityFinder, findsOneWidget);
        final opacityWidget = tester.widget<Opacity>(opacityFinder);
        expect(opacityWidget.opacity, 0.38);

        // Verify surface disabled background color in light mode
        final surface = findButtonSurface(tester, _TestPayButton);
        expect(surface.color, const Color(0xFFE2E2E2));
      },
    );

    testWidgets(
      'disabled button uses dark disabled background color in dark brightness',
      (tester) async {
        await tester.pumpWidget(
          wrapTestApp(
            _TestPayButton(
              onPressed: () {},
              enabled: false,
            ),
            brightness: Brightness.dark,
          ),
        );

        final surface = findButtonSurface(tester, _TestPayButton);
        expect(surface.color, const Color(0xFF2C2C2E));
      },
    );

    testWidgets(
      'explicit brightness parameter overrides platform brightness',
      (tester) async {
        await tester.pumpWidget(
          wrapTestApp(
            _TestPayButton(
              onPressed: () {},
              enabled: false,
              brightness: Brightness.dark,
            ),
            brightness: Brightness.light,
          ),
        );

        final surface = findButtonSurface(tester, _TestPayButton);
        expect(surface.color, const Color(0xFF2C2C2E));
      },
    );

    testWidgets(
      'explicit disabledBackgroundColor is not overridden in dark mode',
      (tester) async {
        await tester.pumpWidget(
          wrapTestApp(
            _TestCustomDisabledPayButton(
              onPressed: () {},
              enabled: false,
            ),
            brightness: Brightness.dark,
          ),
        );

        final surface = findButtonSurface(tester, _TestCustomDisabledPayButton);
        expect(surface.color, const Color(0xFFE2E2E2));
      },
    );

    test('PayButtonFonts contains no CSS-only names', () {
      final allFallbacks = [
        ...PayButtonFonts.paypal,
        ...PayButtonFonts.klarna,
        ...PayButtonFonts.afterpay,
        ...PayButtonFonts.twint,
        ...PayButtonFonts.ideal,
        ...PayButtonFonts.blik,
        ...PayButtonFonts.bancontact,
        ...PayButtonFonts.bizum,
        ...PayButtonFonts.pix,
        ...PayButtonFonts.boleto,
        ...PayButtonFonts.oxxo,
        ...PayButtonFonts.alipay,
        ...PayButtonFonts.wechatPay,
        ...PayButtonFonts.paynow,
        ...PayButtonFonts.promptpay,
        ...PayButtonFonts.upi,
        ...PayButtonFonts.wero,
      ];

      expect(allFallbacks.contains('-apple-system'), isFalse);
      expect(allFallbacks.contains('BlinkMacSystemFont'), isFalse);
    });
  });

  group('PayButtonColors Brightness Resolution', () {
    test('derives dark and light mode defaults when fields are null', () {
      const colors = PayButtonColors(backgroundColor: _testBlue);

      expect(colors.disabledBackgroundColor, isNull);
      expect(colors.disabledTextColor, isNull);
      expect(colors.disabledProgressColor, isNull);

      expect(
        colors.effectiveDisabledBackgroundColor(Brightness.light),
        const Color(0xFFE2E2E2),
      );
      expect(
        colors.effectiveDisabledBackgroundColor(Brightness.dark),
        const Color(0xFF2C2C2E),
      );

      expect(
        colors.effectiveDisabledTextColor(Brightness.light),
        const Color(0xFF757575),
      );
      expect(
        colors.effectiveDisabledTextColor(Brightness.dark),
        const Color(0xFF8E8E93),
      );

      expect(
        colors.effectiveDisabledProgressColor(Brightness.light),
        const Color(0xFF9E9E9E),
      );
      expect(
        colors.effectiveDisabledProgressColor(Brightness.dark),
        const Color(0xFF636366),
      );
    });

    test('preserves explicit disabled colors regardless of brightness', () {
      const colors = PayButtonColors(
        backgroundColor: _testBlue,
        disabledBackgroundColor: Color(0xFFE2E2E2),
        disabledTextColor: Color(0xFF112233),
        disabledProgressColor: Color(0xFF445566),
      );

      expect(
        colors.effectiveDisabledBackgroundColor(Brightness.dark),
        const Color(0xFFE2E2E2),
      );
      expect(
        colors.effectiveDisabledBackgroundColor(Brightness.light),
        const Color(0xFFE2E2E2),
      );

      expect(
        colors.effectiveDisabledTextColor(Brightness.dark),
        const Color(0xFF112233),
      );
      expect(
        colors.effectiveDisabledProgressColor(Brightness.dark),
        const Color(0xFF445566),
      );
    });
  });

  group('BrandPayButton & BrandColor Contract', () {
    testWidgets('resolves defaultLightColor in light theme', (tester) async {
      await tester.pumpWidget(
        wrapTestApp(
          Builder(
            builder: (context) {
              final btn = _TestBrandPayButton(onPressed: () {});
              expect(btn.effectiveColor(context), _TestBrandColor.light);
              expect(btn.resolveColors(context).backgroundColor, _testWhite);
              return btn;
            },
          ),
          brightness: Brightness.light,
        ),
      );
    });

    testWidgets('resolves defaultDarkColor in dark theme', (tester) async {
      await tester.pumpWidget(
        wrapTestApp(
          Builder(
            builder: (context) {
              final btn = _TestBrandPayButton(onPressed: () {});
              expect(btn.effectiveColor(context), _TestBrandColor.dark);
              expect(btn.resolveColors(context).backgroundColor, _testBlack);
              return btn;
            },
          ),
          brightness: Brightness.dark,
        ),
      );
    });

    testWidgets('respects explicit brightness override on BrandPayButton', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapTestApp(
          Builder(
            builder: (context) {
              final btn = _TestBrandPayButton(
                onPressed: () {},
                brightness: Brightness.dark,
              );
              expect(btn.effectiveColor(context), _TestBrandColor.dark);
              return btn;
            },
          ),
          brightness: Brightness.light,
        ),
      );
    });

    testWidgets('respects explicit color in both themes', (tester) async {
      await tester.pumpWidget(
        wrapTestApp(
          Builder(
            builder: (context) {
              final btn = _TestBrandPayButton(
                onPressed: () {},
                color: _TestBrandColor.light,
              );
              expect(btn.effectiveColor(context), _TestBrandColor.light);
              return btn;
            },
          ),
          brightness: Brightness.dark,
        ),
      );
    });

    test('falls back to defaultSemanticLabel when semanticLabel is not set',
        () {
      final btn = _TestBrandPayButton(onPressed: () {});
      expect(btn.semanticLabel, 'Test Brand');
    });

    test('prefers custom semanticLabel over defaultSemanticLabel', () {
      final btn = _TestBrandPayButton(
        onPressed: () {},
        semanticLabel: 'Custom Pay',
      );
      expect(btn.semanticLabel, 'Custom Pay');
    });

    test('all 17 brand color enums implement BrandColor', () {
      final brandColors = <BrandColor>[
        PayPalColor.gold,
        KlarnaColor.pink,
        AfterpayColor.mint,
        BlikColor.black,
        TwintColor.black,
        WeroColor.yellow,
        IdealColor.yellow,
        BancontactColor.white,
        BizumColor.white,
        PixColor.teal,
        BoletoColor.white,
        OxxoColor.red,
        AlipayColor.blue,
        WeChatPayColor.green,
        PayNowColor.purple,
        PromptPayColor.blue,
        UpiColor.white,
      ];
      expect(brandColors.length, 17);
      for (final color in brandColors) {
        expect(color.palette, isA<PayButtonColors>());
      }
    });

    testWidgets(
      'isolates surface and content repaints with RepaintBoundary',
      (tester) async {
        await tester.pumpWidget(
          wrapTestApp(_TestPayButton(onPressed: () {})),
        );

        final boundaries = find.descendant(
          of: find.byType(_TestPayButton),
          matching: find.byType(RepaintBoundary),
        );
        expect(boundaries, findsAtLeastNWidgets(2));
      },
    );

    testWidgets(
      'precompiled vector loader resolves synchronously and caches decoded bytes',
      (tester) async {
        await tester.pumpWidget(
          wrapTestApp(VippsButton(onPressed: () {})),
        );

        final graphic = tester.widget<VectorGraphic>(
          find.byType(VectorGraphic),
        );
        final loader = graphic.loader;

        final future1 = loader.loadBytes(null);
        final future2 = loader.loadBytes(null);
        expect(future1, isA<SynchronousFuture<ByteData>>());
        expect(future2, isA<SynchronousFuture<ByteData>>());

        final bytes1 = await future1;
        final bytes2 = await future2;
        expect(bytes1.lengthInBytes, greaterThan(0));
        expect(identical(bytes1, bytes2), isTrue);

        await tester.pumpWidget(
          wrapTestApp(VippsButton(onPressed: () {})),
        );
        final graphicAgain = tester.widget<VectorGraphic>(
          find.byType(VectorGraphic),
        );
        expect(graphicAgain.loader, equals(loader));
      },
    );
  });
}
