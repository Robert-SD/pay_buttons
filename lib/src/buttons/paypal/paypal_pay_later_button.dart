import 'package:flutter/widgets.dart';

import 'paypal_assets.dart';
import 'paypal_button.dart';
import 'paypal_color.dart';
import 'paypal_shape.dart';

/// A specialized PayPal button preconfigured for Pay Later funding.
class PayPalPayLaterButton extends PayPalButton {
  /// Creates a PayPal Pay Later payment button.
  const PayPalPayLaterButton({
    super.key,
    required super.onPressed,
    super.text = 'Pay Later',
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
    super.variant,
    super.textPosition,
    super.color,
    super.shape = PayPalShape.pill,
    super.textStyle,
    super.fontFamily,
    super.fontFamilyFallback,
  });

  @override
  PayPalColor get defaultLightColor => PayPalColor.white;

  @override
  PayPalColor get defaultDarkColor => PayPalColor.black;

  @override
  String get defaultSemanticLabel => 'PayPal Pay Later';

  @override
  Widget buildCompactContent(BuildContext context) {
    return PayPalAssets.payLaterMark(
      color: effectiveColor(context),
      height: compactMarkHeight,
    );
  }

  @override
  Widget buildMediumContent(BuildContext context) {
    return PayPalAssets.payLaterMark(
      color: effectiveColor(context),
      height: mediumLogoHeight,
    );
  }

  @override
  Widget buildFullLogo(BuildContext context) =>
      super.buildMediumContent(context);
}
