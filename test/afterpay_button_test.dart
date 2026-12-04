import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_graphics/vector_graphics.dart';
import 'package:pay_buttons/pay_buttons.dart';

import 'test_helpers.dart';

void main() {
  group('AfterpayButton', () {
    testWidgets('renders mint rounded afterpay button by default', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapTestApp(AfterpayButton(onPressed: () {})),
      );

      expect(find.byType(AfterpayButton), findsOneWidget);
      expect(find.byType(VectorGraphic), findsOneWidget);

      final semantics = tester.getSemantics(find.byType(AfterpayButton));
      expect(semantics.label, contains('Afterpay'));

      final surface = findButtonSurface(tester, AfterpayButton);
      expect(surface.color, const Color(0xFFB2FCE4));
    });

    testWidgets('renders clearpay brand correctly', (tester) async {
      await tester.pumpWidget(
        wrapTestApp(AfterpayButton(
          brand: AfterpayBrand.clearpay,
          onPressed: () {},
        )),
      );

      expect(find.byType(AfterpayButton), findsOneWidget);
      expect(find.byType(VectorGraphic), findsOneWidget);

      final semantics = tester.getSemantics(find.byType(AfterpayButton));
      expect(semantics.label, contains('Clearpay'));
    });

    testWidgets('renders custom text when provided', (tester) async {
      await tester.pumpWidget(
        wrapTestApp(AfterpayButton(text: 'Buy now with', onPressed: () {})),
      );

      expect(find.text('Buy now with'), findsOneWidget);
    });

    testWidgets('renders all AfterpayColor themes without error', (
      tester,
    ) async {
      for (final color in AfterpayColor.values) {
        await tester.pumpWidget(
          wrapTestApp(AfterpayButton(color: color, onPressed: () {})),
        );
        expect(find.byType(AfterpayButton), findsOneWidget);
      }
    });

    testWidgets('renders all AfterpayShape options', (tester) async {
      for (final shape in AfterpayShape.values) {
        await tester.pumpWidget(
          wrapTestApp(AfterpayButton(shape: shape, onPressed: () {})),
        );
        expect(find.byType(AfterpayButton), findsOneWidget);
      }
    });

    testWidgets('applies custom textStyle when provided', (tester) async {
      await tester.pumpWidget(
        wrapTestApp(AfterpayButton(
          text: 'Buy now with',
          onPressed: () {},
          textStyle: const TextStyle(fontWeight: FontWeight.w300),
        )),
      );

      final textWidget = tester.widget<Text>(find.text('Buy now with'));
      expect(textWidget.style?.fontWeight, FontWeight.w300);
    });
  });
}
