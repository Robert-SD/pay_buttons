import 'package:flutter/widgets.dart';

import '../../../base/pay_button.dart';
import '../../../base/pay_button_fonts.dart';
import 'blik_assets.dart';
import 'blik_color.dart';
import 'blik_shape.dart';

/// A BLIK (Poland) payment button.
///
/// Rendered in pure Flutter using vector graphics with full accessibility semantics.
class BlikButton extends BrandPayButton<BlikColor> {
  /// Creates a BLIK payment button.
  const BlikButton({
    super.key,
    required super.onPressed,
    super.text,
    super.textStyle,
    super.fontFamily,
    super.fontFamilyFallback,
    super.isLoading,
    super.enabled,
    super.width,
    super.height = 48.0,
    super.borderRadius,
    super.margin,
    super.padding,
    super.elevation,
    super.brightness,
    super.focusNode,
    super.autofocus,
    super.mouseCursor,
    super.loadingIndicator,
    super.semanticLabel,
    super.variant = PayButtonVariant.responsive,
    super.textPosition = PayButtonTextPosition.leading,
    super.shape = BlikShape.rounded,
    super.color,
  });

  @override
  BlikColor get defaultLightColor => BlikColor.black;

  @override
  BlikColor get defaultDarkColor => BlikColor.white;

  @override
  double get roundedBorderRadius => 6.0;

  @override
  List<String> get defaultFontFamilyFallback => PayButtonFonts.blik;

  @override
  String get defaultSemanticLabel => 'BLIK';

  @override
  Widget buildCompactContent(BuildContext context) {
    return BlikAssets.bMark(
      color: effectiveColor(context),
      height: compactMarkHeight,
    );
  }

  @override
  Widget buildMediumContent(BuildContext context) {
    return BlikAssets.logo(
      color: effectiveColor(context),
      height: mediumLogoHeight,
    );
  }
}
