import 'package:material_ui/material_ui.dart';
import 'package:pay_buttons/pay_buttons.dart';

import 'pages/afterpay_showcase_page.dart';
import 'pages/asian_champions_showcase_page.dart';
import 'pages/european_champions_showcase_page.dart';
import 'pages/klarna_showcase_page.dart';
import 'pages/latin_america_showcase_page.dart';
import 'pages/paypal_showcase_page.dart';

void main() {
  runApp(const PayButtonsExampleApp());
}

class PayButtonsExampleApp extends StatelessWidget {
  const PayButtonsExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pay Buttons Gallery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF003087)),
        useMaterial3: true,
      ),
      home: const CatalogHomePage(),
    );
  }
}

class CatalogHomePage extends StatelessWidget {
  const CatalogHomePage({super.key});

  void _handlePayPress(BuildContext context, String provider) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$provider default button pressed!'),
        backgroundColor: const Color(0xFF1E293B),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pay Buttons Component Catalog'),
        elevation: 1,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding = ((constraints.maxWidth - 720) / 2).clamp(
            16.0,
            double.infinity,
          );
          final contentWidth = constraints.maxWidth - (horizontalPadding * 2);
          final isTwoColumns = contentWidth >= 600;

          final leftButtons = <Widget>[
            PayPalButton(
              shape: PayPalShape.pill,
              onPressed: () => _handlePayPress(context, 'PayPal'),
            ),
            WeroButton(
              shape: WeroShape.pill,
              onPressed: () => _handlePayPress(context, 'Wero'),
            ),
            IdealButton(
              shape: IdealShape.pill,
              onPressed: () => _handlePayPress(context, 'iDEAL'),
            ),
            BlikButton(
              shape: BlikShape.pill,
              onPressed: () => _handlePayPress(context, 'BLIK'),
            ),
            TwintButton(
              shape: TwintShape.pill,
              onPressed: () => _handlePayPress(context, 'TWINT'),
            ),
            PixButton(
              shape: PixShape.pill,
              onPressed: () => _handlePayPress(context, 'Pix'),
            ),
            AlipayButton(
              shape: AlipayShape.pill,
              onPressed: () => _handlePayPress(context, 'Alipay'),
            ),
            WeChatPayButton(
              shape: WeChatPayShape.pill,
              onPressed: () => _handlePayPress(context, 'WeChat Pay'),
            ),
            PromptPayButton(
              shape: PromptPayShape.pill,
              onPressed: () => _handlePayPress(context, 'PromptPay'),
            ),
          ];

          final rightButtons = <Widget>[
            KlarnaButton(
              shape: KlarnaShape.pill,
              onPressed: () => _handlePayPress(context, 'Klarna'),
            ),
            AfterpayButton(
              shape: AfterpayShape.pill,
              onPressed: () => _handlePayPress(context, 'Afterpay'),
            ),
            BancontactButton(
              shape: BancontactShape.pill,
              onPressed: () => _handlePayPress(context, 'Bancontact'),
            ),
            BizumButton(
              shape: BizumShape.pill,
              onPressed: () => _handlePayPress(context, 'Bizum'),
            ),
            VippsButton(
              shape: VippsShape.pill,
              onPressed: () => _handlePayPress(context, 'Vipps'),
            ),
            BoletoButton(
              shape: BoletoShape.pill,
              onPressed: () => _handlePayPress(context, 'Boleto Bancário'),
            ),
            OxxoButton(
              shape: OxxoShape.pill,
              onPressed: () => _handlePayPress(context, 'OXXO'),
            ),
            PayNowButton(
              shape: PayNowShape.pill,
              onPressed: () => _handlePayPress(context, 'PayNow'),
            ),
            UpiButton(
              shape: UpiShape.pill,
              onPressed: () => _handlePayPress(context, 'UPI'),
            ),
          ];

          // Mobile: single column with harmonious color grouping
          final mobileButtons = <Widget>[
            PayPalButton(
              shape: PayPalShape.pill,
              onPressed: () => _handlePayPress(context, 'PayPal'),
            ),
            KlarnaButton(
              shape: KlarnaShape.pill,
              onPressed: () => _handlePayPress(context, 'Klarna'),
            ),
            AfterpayButton(
              shape: AfterpayShape.pill,
              onPressed: () => _handlePayPress(context, 'Afterpay'),
            ),
            WeroButton(
              shape: WeroShape.pill,
              onPressed: () => _handlePayPress(context, 'Wero'),
            ),
            IdealButton(
              shape: IdealShape.pill,
              onPressed: () => _handlePayPress(context, 'iDEAL'),
            ),
            BlikButton(
              shape: BlikShape.pill,
              onPressed: () => _handlePayPress(context, 'BLIK'),
            ),
            TwintButton(
              shape: TwintShape.pill,
              onPressed: () => _handlePayPress(context, 'TWINT'),
            ),
            BancontactButton(
              shape: BancontactShape.pill,
              onPressed: () => _handlePayPress(context, 'Bancontact'),
            ),
            BizumButton(
              shape: BizumShape.pill,
              onPressed: () => _handlePayPress(context, 'Bizum'),
            ),
            VippsButton(
              shape: VippsShape.pill,
              onPressed: () => _handlePayPress(context, 'Vipps'),
            ),
            BoletoButton(
              shape: BoletoShape.pill,
              onPressed: () => _handlePayPress(context, 'Boleto Bancário'),
            ),
            PixButton(
              shape: PixShape.pill,
              onPressed: () => _handlePayPress(context, 'Pix'),
            ),
            OxxoButton(
              shape: OxxoShape.pill,
              onPressed: () => _handlePayPress(context, 'OXXO'),
            ),
            AlipayButton(
              shape: AlipayShape.pill,
              onPressed: () => _handlePayPress(context, 'Alipay'),
            ),
            WeChatPayButton(
              shape: WeChatPayShape.pill,
              onPressed: () => _handlePayPress(context, 'WeChat Pay'),
            ),
            PayNowButton(
              shape: PayNowShape.pill,
              onPressed: () => _handlePayPress(context, 'PayNow'),
            ),
            PromptPayButton(
              shape: PromptPayShape.pill,
              onPressed: () => _handlePayPress(context, 'PromptPay'),
            ),
            UpiButton(
              shape: UpiShape.pill,
              onPressed: () => _handlePayPress(context, 'UPI'),
            ),
          ];

          return ListView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 16.0,
            ),
            children: [
              // Section 1: Default Payment Buttons (Zero Configuration)
              const Text(
                'Default Payment Buttons',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Out-of-the-box payment buttons with provider defaults and zero configuration.',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              ),
              const SizedBox(height: 16),

              if (isTwoColumns)
                for (int i = 0; i < leftButtons.length; i++)
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: i < leftButtons.length - 1 ? 12.0 : 0.0,
                    ),
                    child: Row(
                      children: [
                        Expanded(child: leftButtons[i]),
                        const SizedBox(width: 16),
                        Expanded(child: rightButtons[i]),
                      ],
                    ),
                  )
              else
                for (int i = 0; i < mobileButtons.length; i++)
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: i < mobileButtons.length - 1 ? 12.0 : 0.0,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 320),
                        child: SizedBox(
                          width: double.infinity,
                          child: mobileButtons[i],
                        ),
                      ),
                    ),
                  ),

              const SizedBox(height: 28),

              // Section 2: Customize Payment Buttons
              const Text(
                'Customize Payment Buttons',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Interactive playgrounds to customize colors, shapes, typography, and states.',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              ),
              const SizedBox(height: 12),

              // 1. PayPal Card
              _CatalogCard(
                badgeText: 'PP',
                badgeColor: const Color(0xFFFFC439),
                badgeTextColor: const Color(0xFF003087),
                badgeFontStyle: FontStyle.italic,
                title: 'PayPal & Pay Later',
                subtitle: 'Express Checkout, Pay Later, Pill/Rounded shapes',
                pageBuilder: (_) => const PayPalShowcasePage(),
              ),
              const SizedBox(height: 12),

              // 4. Klarna Card
              _CatalogCard(
                badgeText: 'K.',
                badgeColor: const Color(0xFFFFA8CD),
                badgeTextColor: const Color(0xFF0B051D),
                title: 'Klarna',
                subtitle: 'Pay Now, Pay in 30 days, Slice It, Rounded/Pill',
                pageBuilder: (_) => const KlarnaShowcasePage(),
              ),
              const SizedBox(height: 12),

              // 5. Wero (Vero) Card
              _CatalogCard(
                badgeText: 'W',
                badgeColor: const Color(0xFFFFF48D),
                badgeTextColor: const Color(0xFF1D1C1C),
                badgeFontSize: 20,
                title: 'Wero',
                subtitle:
                    'European Payments Initiative (EPI), Yellow/Black/White',
                pageBuilder: (_) => const EuropeanChampionsShowcasePage(
                  initialChampion: RegionalChampion.wero,
                ),
              ),
              const SizedBox(height: 12),

              // 6. Afterpay / Clearpay Card
              _CatalogCard(
                badgeText: 'ap',
                badgeColor: const Color(0xFFB2FCE4),
                badgeTextColor: Colors.black,
                badgeFontSize: 14,
                title: 'Afterpay / Clearpay',
                subtitle: 'Buy now pay later, Afterpay/Clearpay brand, Mint/Black/White',
                pageBuilder: (_) => const AfterpayShowcasePage(),
              ),
              const SizedBox(height: 12),

              // 8. TWINT (Twins) Card
              _CatalogCard(
                badgeText: 'T',
                badgeColor: const Color(0xFF000000),
                badgeTextColor: const Color(0xFF00A859),
                badgeFontSize: 20,
                title: 'TWINT',
                subtitle: 'Switzerland #1 mobile payment method, Black/White',
                pageBuilder: (_) => const EuropeanChampionsShowcasePage(
                  initialChampion: RegionalChampion.twint,
                ),
              ),
              const SizedBox(height: 12),

              // 9. BLIK (Blick) Card
              _CatalogCard(
                badgeText: 'B',
                badgeColor: const Color(0xFF000000),
                badgeTextColor: const Color(0xFFE30613),
                badgeFontSize: 20,
                title: 'BLIK',
                subtitle:
                    'Poland mobile banking & e-commerce champion, Black/White',
                pageBuilder: (_) => const EuropeanChampionsShowcasePage(
                  initialChampion: RegionalChampion.blik,
                ),
              ),
              const SizedBox(height: 12),

              // 10. iDEAL Card
              _CatalogCard(
                badgeText: 'i|w',
                badgeColor: const Color(0xFFFFF48D),
                badgeTextColor: const Color(0xFF1D1C1C),
                badgeFontSize: 16,
                title: 'iDEAL | Wero',
                subtitle: 'Netherlands online banking migrating to Wero, Yellow/Black/White',
                pageBuilder: (_) => const EuropeanChampionsShowcasePage(
                  initialChampion: RegionalChampion.ideal,
                ),
              ),
              const SizedBox(height: 12),

              // 11. Bancontact (BankContact) Card
              _CatalogCard(
                badgeText: 'BC',
                badgeColor: const Color(0xFF00559F),
                badgeTextColor: const Color(0xFFFFD200),
                badgeFontSize: 14,
                title: 'Bancontact',
                subtitle: 'Belgium market leader in card and digital payments',
                pageBuilder: (_) => const EuropeanChampionsShowcasePage(
                  initialChampion: RegionalChampion.bancontact,
                ),
              ),
              const SizedBox(height: 12),

              // 12. Bizum Card
              _CatalogCard(
                badgeText: 'Bz',
                badgeColor: const Color(0xFF00B4B6),
                badgeTextColor: Colors.white,
                badgeFontSize: 14,
                title: 'Bizum',
                subtitle:
                    'Spain instant account-to-account mobile payment system',
                pageBuilder: (_) => const EuropeanChampionsShowcasePage(
                  initialChampion: RegionalChampion.bizum,
                ),
              ),
              const SizedBox(height: 12),

              // 12b. Vipps Card
              _CatalogCard(
                badgeText: 'V',
                badgeColor: const Color(0xFFFF5B24),
                badgeTextColor: Colors.white,
                badgeFontSize: 20,
                title: 'Vipps',
                subtitle: 'Norway & Nordics mobile payment leader, Orange/White/Black',
                pageBuilder: (_) => const EuropeanChampionsShowcasePage(
                  initialChampion: RegionalChampion.vipps,
                ),
              ),
              const SizedBox(height: 12),

              // 13. Latin America Card
              _CatalogCard(
                badgeText: 'LAT',
                badgeColor: const Color(0xFF00A859),
                badgeTextColor: Colors.white,
                badgeFontSize: 14,
                title: 'Latin America',
                subtitle:
                    'Pix (Brazil), OXXO (Mexico), Boleto Bancário (Brazil)',
                pageBuilder: (_) => const LatinAmericaShowcasePage(),
              ),
              const SizedBox(height: 12),

              // 14. Asian Champions Card
              _CatalogCard(
                badgeText: 'ASIA',
                badgeColor: const Color(0xFFC41230),
                badgeTextColor: Colors.white,
                badgeFontSize: 12,
                title: 'Asian Champions',
                subtitle: 'Alipay, WeChat Pay, PayNow (Singapore), PromptPay (Thailand)',
                pageBuilder: (_) => const AsianChampionsShowcasePage(),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CatalogCard extends StatelessWidget {
  const _CatalogCard({
    required this.badgeText,
    required this.badgeColor,
    required this.badgeTextColor,
    required this.title,
    required this.subtitle,
    required this.pageBuilder,
    this.badgeFontSize,
    this.badgeFontStyle,
  });

  final String badgeText;
  final Color badgeColor;
  final Color badgeTextColor;
  final double? badgeFontSize;
  final FontStyle? badgeFontStyle;
  final String title;
  final String subtitle;
  final WidgetBuilder pageBuilder;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: badgeColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              badgeText,
              style: TextStyle(
                color: badgeTextColor,
                fontWeight: FontWeight.w900,
                fontSize: badgeFontSize,
                fontStyle: badgeFontStyle,
              ),
            ),
          ),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.of(context).push(MaterialPageRoute(builder: pageBuilder));
        },
      ),
    );
  }
}
