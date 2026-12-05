import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_graphics/vector_graphics.dart';
import 'package:pay_buttons/pay_buttons.dart';

import 'test_helpers.dart';

void main() {
  group('PayButtonVariant & PayButtonTextPosition Across All Providers', () {
    testWidgets(
      'PayPalButton supports explicit compact, medium, and full variants',
      (tester) async {
        // Compact
        await tester.pumpWidget(
          wrapTestApp(PayPalButton(
            onPressed: () {},
            variant: PayButtonVariant.compact,
          )),
        );
        // Compact renders only the monogram SVG
        expect(find.byType(VectorGraphic), findsOneWidget);

        // Medium renders monogram + wordmark SVGs
        await tester.pumpWidget(
          wrapTestApp(PayPalButton(
            onPressed: () {},
            variant: PayButtonVariant.medium,
          )),
        );
        expect(find.byType(VectorGraphic), findsNWidgets(2));

        // Full with leading text
        await tester.pumpWidget(
          wrapTestApp(PayPalButton(
            onPressed: () {},
            variant: PayButtonVariant.full,
            text: 'Pay with',
            textPosition: PayButtonTextPosition.leading,
          )),
        );
        expect(find.text('Pay with'), findsOneWidget);
        expect(find.byType(VectorGraphic), findsNWidgets(2));
      },
    );

    testWidgets(
      'AfterpayButton supports explicit compact, medium, and full variants',
      (tester) async {
        // Compact
        await tester.pumpWidget(
          wrapTestApp(AfterpayButton(
            onPressed: () {},
            variant: PayButtonVariant.compact,
          )),
        );
        expect(find.byType(VectorGraphic), findsOneWidget);

        // Full
        await tester.pumpWidget(
          wrapTestApp(AfterpayButton(
            onPressed: () {},
            variant: PayButtonVariant.full,
            text: 'Buy now with',
          )),
        );
        expect(find.text('Buy now with'), findsOneWidget);
      },
    );

    testWidgets(
      'Regional champions support compact and full variants with text positioning',
      (tester) async {
        final regionalButtons = <Widget>[
          WeroButton(onPressed: () {}, variant: PayButtonVariant.compact),
          TwintButton(onPressed: () {}, variant: PayButtonVariant.compact),
          BlikButton(onPressed: () {}, variant: PayButtonVariant.compact),
          IdealButton(onPressed: () {}, variant: PayButtonVariant.compact),
          BancontactButton(onPressed: () {}, variant: PayButtonVariant.compact),
          BizumButton(onPressed: () {}, variant: PayButtonVariant.compact),
          VippsButton(onPressed: () {}, variant: PayButtonVariant.compact),
          PixButton(onPressed: () {}, variant: PayButtonVariant.compact),
          OxxoButton(onPressed: () {}, variant: PayButtonVariant.compact),
          BoletoButton(onPressed: () {}, variant: PayButtonVariant.compact),
          AlipayButton(onPressed: () {}, variant: PayButtonVariant.compact),
          WeChatPayButton(onPressed: () {}, variant: PayButtonVariant.compact),
          PayNowButton(onPressed: () {}, variant: PayButtonVariant.compact),
          PromptPayButton(onPressed: () {}, variant: PayButtonVariant.compact),
          UpiButton(onPressed: () {}, variant: PayButtonVariant.compact),
        ];

        for (final btn in regionalButtons) {
          await tester.pumpWidget(wrapTestApp(btn));
          expect(find.byType(VectorGraphic), findsOneWidget);
        }

        // Check text positioning leading vs trailing on Wero
        await tester.pumpWidget(
          wrapTestApp(WeroButton(
            onPressed: () {},
            text: 'Pay with',
            textPosition: PayButtonTextPosition.leading,
            variant: PayButtonVariant.full,
          )),
        );
        expect(find.text('Pay with'), findsOneWidget);

        await tester.pumpWidget(
          wrapTestApp(BizumButton(
            onPressed: () {},
            text: 'Pay with',
            textPosition: PayButtonTextPosition.trailing,
            variant: PayButtonVariant.full,
          )),
        );
        expect(find.text('Pay with'), findsOneWidget);
      },
    );

    testWidgets(
      'Asian champions support compact, medium, and full variants with text positioning',
      (tester) async {
        // Alipay
        await tester.pumpWidget(
          wrapTestApp(AlipayButton(
            onPressed: () {},
            variant: PayButtonVariant.compact,
          )),
        );
        expect(find.byType(VectorGraphic), findsOneWidget);

        await tester.pumpWidget(
          wrapTestApp(AlipayButton(
            onPressed: () {},
            variant: PayButtonVariant.full,
            text: 'Pay with',
            textPosition: PayButtonTextPosition.leading,
          )),
        );
        expect(find.text('Pay with'), findsOneWidget);

        // WeChat Pay
        await tester.pumpWidget(
          wrapTestApp(WeChatPayButton(
            onPressed: () {},
            variant: PayButtonVariant.compact,
          )),
        );
        expect(find.byType(VectorGraphic), findsOneWidget);

        await tester.pumpWidget(
          wrapTestApp(WeChatPayButton(
            onPressed: () {},
            variant: PayButtonVariant.full,
            text: 'Pay with',
            textPosition: PayButtonTextPosition.trailing,
          )),
        );
        expect(find.text('Pay with'), findsOneWidget);

        // PayNow
        await tester.pumpWidget(
          wrapTestApp(PayNowButton(
            onPressed: () {},
            variant: PayButtonVariant.compact,
          )),
        );
        expect(find.byType(VectorGraphic), findsOneWidget);

        await tester.pumpWidget(
          wrapTestApp(PayNowButton(
            onPressed: () {},
            variant: PayButtonVariant.full,
            text: 'Pay with',
          )),
        );
        expect(find.text('Pay with'), findsOneWidget);

        // PromptPay
        await tester.pumpWidget(
          wrapTestApp(PromptPayButton(
            onPressed: () {},
            variant: PayButtonVariant.compact,
          )),
        );
        expect(find.byType(VectorGraphic), findsOneWidget);

        await tester.pumpWidget(
          wrapTestApp(PromptPayButton(
            onPressed: () {},
            variant: PayButtonVariant.full,
            text: 'Pay with',
          )),
        );
        expect(find.text('Pay with'), findsOneWidget);
      },
    );

    testWidgets('Responsive auto-collapse based on layout width', (
      tester,
    ) async {
      // PayPal at width 60dp collapses to compact
      await tester.pumpWidget(
        wrapTestApp(Center(
          child: PayPalButton(
            width: 60,
            text: 'Buy with',
            onPressed: () {},
          ),
        )),
      );
      expect(find.text('Buy with'), findsNothing);
      expect(find.byType(VectorGraphic), findsOneWidget);

      // PayPal at width 140dp collapses to medium (logo only, no text)
      await tester.pumpWidget(
        wrapTestApp(Center(
          child: PayPalButton(
            width: 140,
            text: 'Buy with',
            onPressed: () {},
          ),
        )),
      );
      expect(find.text('Buy with'), findsNothing);
      expect(find.byType(VectorGraphic), findsNWidgets(2));

      // PayPal at width 250dp displays full variant with text
      await tester.pumpWidget(
        wrapTestApp(Center(
          child: PayPalButton(
            width: 250,
            text: 'Buy with',
            onPressed: () {},
          ),
        )),
      );
      expect(find.text('Buy with'), findsOneWidget);
      expect(find.byType(VectorGraphic), findsNWidgets(2));
    });
  });
}
