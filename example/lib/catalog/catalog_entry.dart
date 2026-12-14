import 'package:material_ui/material_ui.dart';

import '../pages/afterpay_showcase_page.dart';
import '../pages/asian_champions_showcase_page.dart';
import '../pages/european_champions_showcase_page.dart';
import '../pages/klarna_showcase_page.dart';
import '../pages/latin_america_showcase_page.dart';
import '../pages/paypal_showcase_page.dart';

/// One entry of the catalog: a showcase route plus its catalog card styling.
class CatalogEntry {
  /// Creates a catalog entry.
  const CatalogEntry({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.badgeColor,
    required this.badgeTextColor,
    required this.pageBuilder,
    this.badgeFontSize,
    this.badgeFontStyle,
  });

  /// Stable route name, also used as the widget key of the catalog card.
  final String id;

  /// Card title.
  final String title;

  /// Card subtitle.
  final String subtitle;

  /// Text rendered inside the leading badge.
  final String badgeText;

  /// Badge background color.
  final Color badgeColor;

  /// Badge text color.
  final Color badgeTextColor;

  /// Builds the destination page.
  final WidgetBuilder pageBuilder;

  /// Optional badge font size.
  final double? badgeFontSize;

  /// Optional badge font style.
  final FontStyle? badgeFontStyle;

  /// Route pushed when the card is tapped.
  Route<void> get route => MaterialPageRoute<void>(
    builder: pageBuilder,
    settings: RouteSettings(name: id),
  );
}

/// Catalog routes, ordered as displayed on the home page.
final List<CatalogEntry> catalogEntries = <CatalogEntry>[
  CatalogEntry(
    id: '/paypal',
    badgeText: 'PP',
    badgeColor: const Color(0xFFFFC439),
    badgeTextColor: const Color(0xFF003087),
    badgeFontStyle: FontStyle.italic,
    title: 'PayPal & Pay Later',
    subtitle: 'Express Checkout, Pay Later, Pill/Rounded shapes',
    pageBuilder: (_) => const PayPalShowcasePage(),
  ),
  CatalogEntry(
    id: '/klarna',
    badgeText: 'K.',
    badgeColor: const Color(0xFFFFA8CD),
    badgeTextColor: const Color(0xFF0B051D),
    title: 'Klarna',
    subtitle: 'Pay Now, Pay in 30 days, Slice It, Rounded/Pill',
    pageBuilder: (_) => const KlarnaShowcasePage(),
  ),
  CatalogEntry(
    id: '/wero',
    badgeText: 'W',
    badgeColor: const Color(0xFFFFF48D),
    badgeTextColor: const Color(0xFF1D1C1C),
    badgeFontSize: 20,
    title: 'Wero',
    subtitle: 'European Payments Initiative (EPI), Yellow/Black/White',
    pageBuilder: (_) => const EuropeanChampionsShowcasePage(
      initialChampion: RegionalChampion.wero,
    ),
  ),
  CatalogEntry(
    id: '/afterpay',
    badgeText: 'ap',
    badgeColor: const Color(0xFFB2FCE4),
    badgeTextColor: Colors.black,
    badgeFontSize: 14,
    title: 'Afterpay / Clearpay',
    subtitle: 'Buy now pay later, Afterpay/Clearpay brand, Mint/Black/White',
    pageBuilder: (_) => const AfterpayShowcasePage(),
  ),
  CatalogEntry(
    id: '/twint',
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
  CatalogEntry(
    id: '/blik',
    badgeText: 'B',
    badgeColor: const Color(0xFF000000),
    badgeTextColor: const Color(0xFFE30613),
    badgeFontSize: 20,
    title: 'BLIK',
    subtitle: 'Poland mobile banking & e-commerce champion, Black/White',
    pageBuilder: (_) => const EuropeanChampionsShowcasePage(
      initialChampion: RegionalChampion.blik,
    ),
  ),
  CatalogEntry(
    id: '/ideal',
    badgeText: 'i|w',
    badgeColor: const Color(0xFFFFF48D),
    badgeTextColor: const Color(0xFF1D1C1C),
    badgeFontSize: 16,
    title: 'iDEAL | Wero',
    subtitle:
        'Netherlands online banking migrating to Wero, Yellow/Black/White',
    pageBuilder: (_) => const EuropeanChampionsShowcasePage(
      initialChampion: RegionalChampion.ideal,
    ),
  ),
  CatalogEntry(
    id: '/bancontact',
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
  CatalogEntry(
    id: '/bizum',
    badgeText: 'Bz',
    badgeColor: const Color(0xFF00B4B6),
    badgeTextColor: Colors.white,
    badgeFontSize: 14,
    title: 'Bizum',
    subtitle: 'Spain instant account-to-account mobile payment system',
    pageBuilder: (_) => const EuropeanChampionsShowcasePage(
      initialChampion: RegionalChampion.bizum,
    ),
  ),
  CatalogEntry(
    id: '/vipps',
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
  CatalogEntry(
    id: '/latin-america',
    badgeText: 'LAT',
    badgeColor: const Color(0xFF00A859),
    badgeTextColor: Colors.white,
    badgeFontSize: 14,
    title: 'Latin America',
    subtitle: 'Pix (Brazil), OXXO (Mexico), Boleto Bancário (Brazil)',
    pageBuilder: (_) => const LatinAmericaShowcasePage(),
  ),
  CatalogEntry(
    id: '/asia',
    badgeText: 'ASIA',
    badgeColor: const Color(0xFFC41230),
    badgeTextColor: Colors.white,
    badgeFontSize: 12,
    title: 'Asian Champions',
    subtitle: 'Alipay, WeChat Pay, PayNow (Singapore), PromptPay (Thailand)',
    pageBuilder: (_) => const AsianChampionsShowcasePage(),
  ),
];
