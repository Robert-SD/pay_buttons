import '../../../base/pay_button_vector.dart';
import 'package:flutter/widgets.dart';
import 'package:vector_graphics/vector_graphics.dart';

import 'wero_color.dart';

/// Vector asset generator for Wero (European Payments Initiative) branding.
class WeroAssets {
  WeroAssets._();

  /// Renders the official Wero wordmark logo.
  static Widget logo({required WeroColor color, double height = 22.0}) {
    final VecBytesLoader loader =
        color == WeroColor.black ? _weroLightVec : _weroDarkVec;

    return VectorGraphic(
      loader: loader,
      height: height,
      fit: BoxFit.contain,
    );
  }

  /// Renders the standalone Wero 'w' monogram vector.
  static Widget wMark({required WeroColor color, double height = 22.0}) {
    final VecBytesLoader loader =
        color == WeroColor.black ? _weroMarkLightVec : _weroMarkDarkVec;

    return VectorGraphic(
      loader: loader,
      height: height,
      fit: BoxFit.contain,
    );
  }

  // BEGIN GENERATED VEC ASSETS
  static const VecBytesLoader _weroMarkLightVec = VecBytesLoader(
      'Yi2IAAEpAAB0QgAAJEIc/////wMAAP//GwAAAA8AAAAAAQEBAQEBAQEBAQEBAQMcAAAAALH/'
      'QkL+t4Y/MEwnQj2swUFHQwxC/reGP6H4zkH+t4Y/JXWYQT2swUGX/0JB/reGPwAAAAD+t4Y/'
      '4lhfQd5TH0Lx479B3lMfQjy980EwzJVBypQTQt5TH0IE5ztC3lMfQpe/c0L+t4Y/sf9CQv63'
      'hj8wHgAAAAD//w==');

  static const VecBytesLoader _weroMarkDarkVec = VecBytesLoader(
      'Yi2IAAEpAAB0QgAAJEIcHBwd/wMAAP//GwAAAA8AAAAAAQEBAQEBAQEBAQEBAQMcAAAAALH/'
      'QkL+t4Y/MEwnQj2swUFHQwxC/reGP6H4zkH+t4Y/JXWYQT2swUGX/0JB/reGPwAAAAD+t4Y/'
      '4lhfQd5TH0Lx479B3lMfQjy980EwzJVBypQTQt5TH0IE5ztC3lMfQpe/c0L+t4Y/sf9CQv63'
      'hj8wHgAAAAD//w==');

  static const VecBytesLoader _weroLightVec = VecBytesLoader(
      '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'
      'HgMAAgD//x4EAAAA//8eBQAAAP//');

  static const VecBytesLoader _weroDarkVec = VecBytesLoader(
      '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'
      'HgMAAgD//x4EAAAA//8eBQAAAP//');
  // END GENERATED VEC ASSETS
}
