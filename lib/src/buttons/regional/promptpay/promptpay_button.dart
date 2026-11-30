import 'package:flutter/widgets.dart';

import '../../../base/pay_button.dart';
import '../../../base/pay_button_fonts.dart';
import 'promptpay_assets.dart';
import 'promptpay_color.dart';
import 'promptpay_shape.dart';

/// A PromptPay (Thailand) payment button.
///
/// Rendered in pure Flutter using vector graphics with full accessibility semantics.
class PromptPayButton extends BrandPayButton<PromptPayColor> {
  /// Creates a PromptPay payment button.
  const PromptPayButton({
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
    super.shape = PromptPayShape.rounded,
    super.color,
  });

  @override
  PromptPayColor get defaultLightColor => PromptPayColor.blue;

  @override
  PromptPayColor get defaultDarkColor => PromptPayColor.black;

  @override
  double get roundedBorderRadius => 6.0;

  @override
  List<String> get defaultFontFamilyFallback => PayButtonFonts.promptpay;

  @override
  String get defaultSemanticLabel => 'PromptPay';

  @override
  double get compactMarkHeight => (height * 0.52).clamp(20.0, 30.0);

  @override
  double get mediumLogoHeight => (height * 0.46).clamp(18.0, 26.0);

  @override
  Widget buildCompactContent(BuildContext context) {
    return PromptPayAssets.emblem(
      color: effectiveColor(context),
      height: compactMarkHeight,
    );
  }

  @override
  Widget buildMediumContent(BuildContext context) {
    return PromptPayAssets.logo(
      color: effectiveColor(context),
      height: mediumLogoHeight,
    );
  }
}
