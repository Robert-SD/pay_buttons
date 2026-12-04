import 'package:flutter/widgets.dart';

import '../../../base/pay_button.dart';
import '../../../base/pay_button_fonts.dart';
import 'vipps_assets.dart';
import 'vipps_color.dart';
import 'vipps_shape.dart';

/// A Vipps (Norway / Nordics) payment button.
///
/// Rendered in pure Flutter using vector graphics with full accessibility semantics.
class VippsButton extends BrandPayButton<VippsColor> {
  /// Creates a Vipps payment button.
  const VippsButton({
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
    super.shape = VippsShape.rounded,
    super.color,
  });

  @override
  VippsColor get defaultLightColor => VippsColor.orange;

  @override
  VippsColor get defaultDarkColor => VippsColor.black;

  @override
  double get roundedBorderRadius => 6.0;

  @override
  List<String> get defaultFontFamilyFallback => PayButtonFonts.vipps;

  @override
  String get defaultSemanticLabel => 'Vipps';

  @override
  double get compactMarkHeight => (height * 0.44).clamp(18.0, 24.0);

  @override
  double get mediumLogoHeight => (height * 0.48).clamp(20.0, 26.0);

  @override
  Widget buildCompactContent(BuildContext context) {
    return VippsAssets.smile(
      color: effectiveColor(context),
      height: compactMarkHeight,
    );
  }

  @override
  Widget buildMediumContent(BuildContext context) {
    return VippsAssets.logo(
      color: effectiveColor(context),
      height: mediumLogoHeight,
    );
  }
}
