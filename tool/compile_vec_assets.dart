import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:vector_graphics_compiler/vector_graphics_compiler.dart';

const String _beginMarker = '  // BEGIN GENERATED VEC ASSETS';
const String _endMarker = '  // END GENERATED VEC ASSETS';

typedef _AssetEntry = ({String constName, String svgPath});

const Map<String, List<_AssetEntry>> _manifest = <String, List<_AssetEntry>>{
  'lib/src/buttons/afterpay/afterpay_assets.dart': <_AssetEntry>[
    (
      constName: '_loopBadgeBlackVec',
      svgPath: 'tool/svgs/afterpay/loopBadgeBlack.svg',
    ),
    (
      constName: '_loopBadgeMintVec',
      svgPath: 'tool/svgs/afterpay/loopBadgeMint.svg',
    ),
    (
      constName: '_afterpayLockupBlackVec',
      svgPath: 'tool/svgs/afterpay/afterpayLockupBlack.svg',
    ),
    (
      constName: '_afterpayLockupMintVec',
      svgPath: 'tool/svgs/afterpay/afterpayLockupMint.svg',
    ),
    (
      constName: '_clearpayLockupBlackVec',
      svgPath: 'tool/svgs/afterpay/clearpayLockupBlack.svg',
    ),
    (
      constName: '_clearpayLockupMintVec',
      svgPath: 'tool/svgs/afterpay/clearpayLockupMint.svg',
    ),
  ],
  'lib/src/buttons/klarna/klarna_assets.dart': <_AssetEntry>[
    (
      constName: '_klarnaWordmarkDarkVec',
      svgPath: 'tool/svgs/klarna/klarnaWordmarkDark.svg',
    ),
    (
      constName: '_klarnaWordmarkLightVec',
      svgPath: 'tool/svgs/klarna/klarnaWordmarkLight.svg',
    ),
    (
      constName: '_klarnaMonogramDarkVec',
      svgPath: 'tool/svgs/klarna/klarnaMonogramDark.svg',
    ),
    (
      constName: '_klarnaMonogramPinkVec',
      svgPath: 'tool/svgs/klarna/klarnaMonogramPink.svg',
    ),
  ],
  'lib/src/buttons/paypal/paypal_assets.dart': <_AssetEntry>[
    (
      constName: '_ppMonogramBlueVec',
      svgPath: 'tool/svgs/paypal/ppMonogramBlue.svg',
    ),
    (
      constName: '_ppMonogramBlackVec',
      svgPath: 'tool/svgs/paypal/ppMonogramBlack.svg',
    ),
    (
      constName: '_ppMonogramGoldVec',
      svgPath: 'tool/svgs/paypal/ppMonogramGold.svg',
    ),
    (
      constName: '_payPalWordmarkBlueVec',
      svgPath: 'tool/svgs/paypal/payPalWordmarkBlue.svg',
    ),
    (
      constName: '_payPalWordmarkBlackVec',
      svgPath: 'tool/svgs/paypal/payPalWordmarkBlack.svg',
    ),
    (
      constName: '_payPalWordmarkGoldVec',
      svgPath: 'tool/svgs/paypal/payPalWordmarkGold.svg',
    ),
    (
      constName: '_payLaterMarkBlueVec',
      svgPath: 'tool/svgs/paypal/payLaterMarkBlue.svg',
    ),
    (
      constName: '_payLaterMarkGoldVec',
      svgPath: 'tool/svgs/paypal/payLaterMarkGold.svg',
    ),
  ],
  'lib/src/buttons/regional/alipay/alipay_assets.dart': <_AssetEntry>[
    (
      constName: '_alipayEmblemBlueVec',
      svgPath: 'tool/svgs/alipay/alipayEmblemBlue.svg',
    ),
    (
      constName: '_alipayEmblemDefaultVec',
      svgPath: 'tool/svgs/alipay/alipayEmblemDefault.svg',
    ),
    (
      constName: '_alipayLogoBlueVec',
      svgPath: 'tool/svgs/alipay/alipayLogoBlue.svg',
    ),
    (
      constName: '_alipayLogoWhiteVec',
      svgPath: 'tool/svgs/alipay/alipayLogoWhite.svg',
    ),
    (
      constName: '_alipayLogoBlackVec',
      svgPath: 'tool/svgs/alipay/alipayLogoBlack.svg',
    ),
  ],
  'lib/src/buttons/regional/bancontact/bancontact_assets.dart': <_AssetEntry>[
    (
      constName: '_bancontactWingsVec',
      svgPath: 'tool/svgs/bancontact/bancontactWings.svg',
    ),
    (
      constName: '_bancontactLightVec',
      svgPath: 'tool/svgs/bancontact/bancontactLight.svg',
    ),
    (
      constName: '_bancontactDarkVec',
      svgPath: 'tool/svgs/bancontact/bancontactDark.svg',
    ),
  ],
  'lib/src/buttons/regional/bizum/bizum_assets.dart': <_AssetEntry>[
    (
      constName: '_bizumAsteriskLightVec',
      svgPath: 'tool/svgs/bizum/bizumAsteriskLight.svg',
    ),
    (
      constName: '_bizumAsteriskDarkVec',
      svgPath: 'tool/svgs/bizum/bizumAsteriskDark.svg',
    ),
    (
      constName: '_bizumLightVec',
      svgPath: 'tool/svgs/bizum/bizumLight.svg',
    ),
    (
      constName: '_bizumDarkVec',
      svgPath: 'tool/svgs/bizum/bizumDark.svg',
    ),
  ],
  'lib/src/buttons/regional/blik/blik_assets.dart': <_AssetEntry>[
    (
      constName: '_blikMarkLightVec',
      svgPath: 'tool/svgs/blik/blikMarkLight.svg',
    ),
    (
      constName: '_blikMarkDarkVec',
      svgPath: 'tool/svgs/blik/blikMarkDark.svg',
    ),
    (
      constName: '_blikLightVec',
      svgPath: 'tool/svgs/blik/blikLight.svg',
    ),
    (
      constName: '_blikDarkVec',
      svgPath: 'tool/svgs/blik/blikDark.svg',
    ),
  ],
  'lib/src/buttons/regional/boleto/boleto_assets.dart': <_AssetEntry>[
    (
      constName: '_boletoBarcodeWhiteVec',
      svgPath: 'tool/svgs/boleto/boletoBarcodeWhite.svg',
    ),
    (
      constName: '_boletoBarcodeDarkVec',
      svgPath: 'tool/svgs/boleto/boletoBarcodeDark.svg',
    ),
  ],
  'lib/src/buttons/regional/ideal/ideal_assets.dart': <_AssetEntry>[
    (
      constName: '_idealEmblemVec',
      svgPath: 'tool/svgs/ideal/idealEmblem.svg',
    ),
    (
      constName: '_idealWeroLightVec',
      svgPath: 'tool/svgs/ideal/idealWeroLight.svg',
    ),
    (
      constName: '_idealWeroDarkVec',
      svgPath: 'tool/svgs/ideal/idealWeroDark.svg',
    ),
  ],
  'lib/src/buttons/regional/oxxo/oxxo_assets.dart': <_AssetEntry>[
    (
      constName: '_oxxoOMarkWhiteVec',
      svgPath: 'tool/svgs/oxxo/oxxoOMarkWhite.svg',
    ),
    (
      constName: '_oxxoOMarkRedVec',
      svgPath: 'tool/svgs/oxxo/oxxoOMarkRed.svg',
    ),
    (
      constName: '_oxxoFullBadgeVec',
      svgPath: 'tool/svgs/oxxo/oxxoFullBadge.svg',
    ),
  ],
  'lib/src/buttons/regional/paynow/paynow_assets.dart': <_AssetEntry>[
    (
      constName: '_payNowEmblemMagentaVec',
      svgPath: 'tool/svgs/paynow/payNowEmblemMagenta.svg',
    ),
    (
      constName: '_payNowEmblemPurpleVec',
      svgPath: 'tool/svgs/paynow/payNowEmblemPurple.svg',
    ),
    (
      constName: '_payNowLogoPurpleVec',
      svgPath: 'tool/svgs/paynow/payNowLogoPurple.svg',
    ),
    (
      constName: '_payNowLogoWhiteVec',
      svgPath: 'tool/svgs/paynow/payNowLogoWhite.svg',
    ),
  ],
  'lib/src/buttons/regional/pix/pix_assets.dart': <_AssetEntry>[
    (
      constName: '_pixEmblemWhiteVec',
      svgPath: 'tool/svgs/pix/pixEmblemWhite.svg',
    ),
    (
      constName: '_pixEmblemTealVec',
      svgPath: 'tool/svgs/pix/pixEmblemTeal.svg',
    ),
    (
      constName: '_pixLogoTealVec',
      svgPath: 'tool/svgs/pix/pixLogoTeal.svg',
    ),
    (
      constName: '_pixLogoWhiteVec',
      svgPath: 'tool/svgs/pix/pixLogoWhite.svg',
    ),
    (
      constName: '_pixLogoBlackVec',
      svgPath: 'tool/svgs/pix/pixLogoBlack.svg',
    ),
  ],
  'lib/src/buttons/regional/promptpay/promptpay_assets.dart': <_AssetEntry>[
    (
      constName: '_promptPayEmblemWhiteVec',
      svgPath: 'tool/svgs/promptpay/promptPayEmblemWhite.svg',
    ),
    (
      constName: '_promptPayEmblemDefaultVec',
      svgPath: 'tool/svgs/promptpay/promptPayEmblemDefault.svg',
    ),
    (
      constName: '_promptPayLogoDarkVec',
      svgPath: 'tool/svgs/promptpay/promptPayLogoDark.svg',
    ),
    (
      constName: '_promptPayLogoLightVec',
      svgPath: 'tool/svgs/promptpay/promptPayLogoLight.svg',
    ),
  ],
  'lib/src/buttons/regional/twint/twint_assets.dart': <_AssetEntry>[
    (
      constName: '_twintBeaconVec',
      svgPath: 'tool/svgs/twint/twintBeacon.svg',
    ),
    (
      constName: '_twintLightVec',
      svgPath: 'tool/svgs/twint/twintLight.svg',
    ),
    (
      constName: '_twintDarkVec',
      svgPath: 'tool/svgs/twint/twintDark.svg',
    ),
  ],
  'lib/src/buttons/regional/upi/upi_assets.dart': <_AssetEntry>[
    (
      constName: '_upiLogoWhiteVec',
      svgPath: 'tool/svgs/upi/upiLogoWhite.svg',
    ),
    (
      constName: '_upiLogoDarkVec',
      svgPath: 'tool/svgs/upi/upiLogoDark.svg',
    ),
    (
      constName: '_upiLogoOrangeVec',
      svgPath: 'tool/svgs/upi/upiLogoOrange.svg',
    ),
    (
      constName: '_upiEmblemDefaultVec',
      svgPath: 'tool/svgs/upi/upiEmblemDefault.svg',
    ),
    (
      constName: '_upiEmblemOrangeVec',
      svgPath: 'tool/svgs/upi/upiEmblemOrange.svg',
    ),
  ],
  'lib/src/buttons/regional/vipps/vipps_assets.dart': <_AssetEntry>[
    (
      constName: '_vippsLogoLightVec',
      svgPath: 'tool/svgs/vipps/vippsLogoLight.svg',
    ),
    (
      constName: '_vippsLogoOrangeVec',
      svgPath: 'tool/svgs/vipps/vippsLogoOrange.svg',
    ),
    (
      constName: '_vippsSmileLightVec',
      svgPath: 'tool/svgs/vipps/vippsSmileLight.svg',
    ),
    (
      constName: '_vippsSmileOrangeVec',
      svgPath: 'tool/svgs/vipps/vippsSmileOrange.svg',
    ),
  ],
  'lib/src/buttons/regional/wechat_pay/wechat_pay_assets.dart': <_AssetEntry>[
    (
      constName: '_weChatPayEmblemWhiteVec',
      svgPath: 'tool/svgs/wechat_pay/weChatPayEmblemWhite.svg',
    ),
    (
      constName: '_weChatPayEmblemGreenVec',
      svgPath: 'tool/svgs/wechat_pay/weChatPayEmblemGreen.svg',
    ),
    (
      constName: '_weChatPayLogoWhiteVec',
      svgPath: 'tool/svgs/wechat_pay/weChatPayLogoWhite.svg',
    ),
    (
      constName: '_weChatPayLogoDarkVec',
      svgPath: 'tool/svgs/wechat_pay/weChatPayLogoDark.svg',
    ),
    (
      constName: '_weChatPayLogoBlackBgVec',
      svgPath: 'tool/svgs/wechat_pay/weChatPayLogoBlackBg.svg',
    ),
  ],
  'lib/src/buttons/regional/wero/wero_assets.dart': <_AssetEntry>[
    (
      constName: '_weroMarkLightVec',
      svgPath: 'tool/svgs/wero/weroMarkLight.svg',
    ),
    (
      constName: '_weroMarkDarkVec',
      svgPath: 'tool/svgs/wero/weroMarkDark.svg',
    ),
    (
      constName: '_weroLightVec',
      svgPath: 'tool/svgs/wero/weroLight.svg',
    ),
    (
      constName: '_weroDarkVec',
      svgPath: 'tool/svgs/wero/weroDark.svg',
    ),
  ],
};

void main() {
  var totalCompiled = 0;
  var totalSvgBytes = 0;
  var totalVecBytes = 0;

  for (final MapEntry<String, List<_AssetEntry>> target in _manifest.entries) {
    final file = File(target.key);
    if (!file.existsSync()) {
      stderr.writeln('Missing target file: ${target.key}');
      exitCode = 1;
      return;
    }

    final String source = file.readAsStringSync();
    final int beginIdx = source.indexOf(_beginMarker);
    final int endIdx = source.indexOf(_endMarker);
    if (beginIdx == -1 || endIdx == -1 || endIdx <= beginIdx) {
      stderr.writeln(
        'Missing or malformed generated markers in ${target.key}',
      );
      exitCode = 1;
      return;
    }

    final generated = StringBuffer()..writeln(_beginMarker);
    for (var i = 0; i < target.value.length; i++) {
      final entry = target.value[i];
      final svgFile = File(entry.svgPath);
      if (!svgFile.existsSync()) {
        stderr.writeln('Missing SVG file: ${entry.svgPath}');
        exitCode = 1;
        return;
      }

      final String svgXml = svgFile.readAsStringSync();
      totalSvgBytes += utf8.encode(svgXml).length;

      final Uint8List bytes = encodeSvg(
        xml: svgXml,
        debugName: entry.svgPath,
        enableClippingOptimizer: false,
        enableMaskingOptimizer: false,
        enableOverdrawOptimizer: false,
      );
      totalVecBytes += bytes.length;
      totalCompiled++;

      final String encoded = base64Encode(bytes);
      generated.writeln(
        '  static const VecBytesLoader ${entry.constName} = VecBytesLoader(',
      );
      for (var offset = 0; offset < encoded.length; offset += 72) {
        final int end =
            (offset + 72 < encoded.length) ? offset + 72 : encoded.length;
        generated.writeln("    '${encoded.substring(offset, end)}'");
      }
      generated.writeln('  );');
      if (i < target.value.length - 1) {
        generated.writeln();
      }
    }
    generated.write(_endMarker);

    final String updated = source.substring(0, beginIdx) +
        generated.toString() +
        source.substring(endIdx + _endMarker.length);
    file.writeAsStringSync(updated);
  }

  stdout.writeln(
    'Compiled $totalCompiled SVGs '
    '(${(totalSvgBytes / 1024).toStringAsFixed(1)} KB XML -> '
    '${(totalVecBytes / 1024).toStringAsFixed(1)} KB .vec binary).',
  );
}
