import 'package:material_ui/material_ui.dart';
import 'package:pay_buttons/pay_buttons.dart';

import '../app/showcase_theme.dart';
import '../showcase/showcase_feedback.dart';

/// Provider rendered in the zero-configuration section of the catalog.
enum CatalogProvider {
  /// PayPal express checkout.
  paypal('PayPal'),

  /// Klarna pay now / pay later.
  klarna('Klarna'),

  /// Afterpay / Clearpay.
  afterpay('Afterpay'),

  /// Wero (EPI).
  wero('Wero'),

  /// iDEAL.
  ideal('iDEAL'),

  /// BLIK.
  blik('BLIK'),

  /// TWINT.
  twint('TWINT'),

  /// Bancontact.
  bancontact('Bancontact'),

  /// Bizum.
  bizum('Bizum'),

  /// Vipps.
  vipps('Vipps'),

  /// Boleto Bancário.
  boleto('Boleto Bancário'),

  /// Pix.
  pix('Pix'),

  /// OXXO.
  oxxo('OXXO'),

  /// Alipay.
  alipay('Alipay'),

  /// WeChat Pay.
  wechatPay('WeChat Pay'),

  /// PayNow.
  payNow('PayNow'),

  /// PromptPay.
  promptPay('PromptPay'),

  /// UPI.
  upi('UPI');

  const CatalogProvider(this.label);

  /// Human readable provider name, also used in the press feedback.
  final String label;
}

/// Left column of the two-column layout.
const List<CatalogProvider> catalogLeftColumn = <CatalogProvider>[
  CatalogProvider.paypal,
  CatalogProvider.wero,
  CatalogProvider.ideal,
  CatalogProvider.blik,
  CatalogProvider.twint,
  CatalogProvider.pix,
  CatalogProvider.alipay,
  CatalogProvider.wechatPay,
  CatalogProvider.promptPay,
];

/// Right column of the two-column layout.
const List<CatalogProvider> catalogRightColumn = <CatalogProvider>[
  CatalogProvider.klarna,
  CatalogProvider.afterpay,
  CatalogProvider.bancontact,
  CatalogProvider.bizum,
  CatalogProvider.vipps,
  CatalogProvider.boleto,
  CatalogProvider.oxxo,
  CatalogProvider.payNow,
  CatalogProvider.upi,
];

/// Single-column order used on narrow viewports.
const List<CatalogProvider> catalogSingleColumn = <CatalogProvider>[
  CatalogProvider.paypal,
  CatalogProvider.klarna,
  CatalogProvider.afterpay,
  CatalogProvider.wero,
  CatalogProvider.ideal,
  CatalogProvider.blik,
  CatalogProvider.twint,
  CatalogProvider.bancontact,
  CatalogProvider.bizum,
  CatalogProvider.vipps,
  CatalogProvider.boleto,
  CatalogProvider.pix,
  CatalogProvider.oxxo,
  CatalogProvider.alipay,
  CatalogProvider.wechatPay,
  CatalogProvider.payNow,
  CatalogProvider.promptPay,
  CatalogProvider.upi,
];

/// Builds the zero-configuration button for [provider].
Widget buildCatalogButton(CatalogProvider provider, VoidCallback onPressed) {
  return switch (provider) {
    CatalogProvider.paypal => PayPalButton(
      shape: PayPalShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.klarna => KlarnaButton(
      shape: KlarnaShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.afterpay => AfterpayButton(
      shape: AfterpayShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.wero => WeroButton(
      shape: WeroShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.ideal => IdealButton(
      shape: IdealShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.blik => BlikButton(
      shape: BlikShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.twint => TwintButton(
      shape: TwintShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.bancontact => BancontactButton(
      shape: BancontactShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.bizum => BizumButton(
      shape: BizumShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.vipps => VippsButton(
      shape: VippsShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.boleto => BoletoButton(
      shape: BoletoShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.pix => PixButton(
      shape: PixShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.oxxo => OxxoButton(
      shape: OxxoShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.alipay => AlipayButton(
      shape: AlipayShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.wechatPay => WeChatPayButton(
      shape: WeChatPayShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.payNow => PayNowButton(
      shape: PayNowShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.promptPay => PromptPayButton(
      shape: PromptPayShape.pill,
      onPressed: onPressed,
    ),
    CatalogProvider.upi => UpiButton(
      shape: UpiShape.pill,
      onPressed: onPressed,
    ),
  };
}

/// Section listing every provider with its default configuration.
class DefaultButtonsSection extends StatelessWidget {
  /// Creates the zero-configuration section.
  const DefaultButtonsSection({super.key});

  @override
  Widget build(BuildContext context) {
    void handlePress(CatalogProvider provider) => ShowcaseFeedback.show(
      context,
      '${provider.label} default button pressed!',
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text(
          'Default Payment Buttons',
          style: ShowcaseTheme.sectionTitle,
        ),
        const SizedBox(height: 6),
        Text(
          'Out-of-the-box payment buttons with provider defaults and zero '
          'configuration.',
          style: ShowcaseTheme.sectionDescription,
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            if (constraints.maxWidth >= 600) {
              return Column(
                children: <Widget>[
                  for (int i = 0; i < catalogLeftColumn.length; i++)
                    Padding(
                      padding: EdgeInsets.only(
                        bottom: i < catalogLeftColumn.length - 1 ? 12.0 : 0.0,
                      ),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: buildCatalogButton(
                              catalogLeftColumn[i],
                              () => handlePress(catalogLeftColumn[i]),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: buildCatalogButton(
                              catalogRightColumn[i],
                              () => handlePress(catalogRightColumn[i]),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              );
            }

            return Column(
              children: <Widget>[
                for (int i = 0; i < catalogSingleColumn.length; i++)
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: i < catalogSingleColumn.length - 1 ? 12.0 : 0.0,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 320),
                        child: SizedBox(
                          width: double.infinity,
                          child: buildCatalogButton(
                            catalogSingleColumn[i],
                            () => handlePress(catalogSingleColumn[i]),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
