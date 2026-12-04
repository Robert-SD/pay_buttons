import 'package:flutter/widgets.dart';

import '../../../base/brand_color.dart';
import '../../../base/pay_button_colors.dart';

/// Supported color schemes for Vipps buttons.
enum VippsColor implements BrandColor {
  /// Signature Vipps Orange (`#FF5B24`) with white logo and typography.
  orange(
    PayButtonColors(
      backgroundColor: Color(0xFFFF5B24),
      textColor: Color(0xFFFFFFFF),
    ),
  ),

  /// Clean White (`#FFFFFF`) with border (`#D1D5DB`) and orange logo.
  white(
    PayButtonColors(
      backgroundColor: Color(0xFFFFFFFF),
      borderColor: Color(0xFFD1D5DB),
      borderWidth: 1.0,
      textColor: Color(0xFF000000),
      progressColor: Color(0xFFFF5B24),
    ),
  ),

  /// High-contrast Black (`#000000`) with white logo and typography.
  black(
    PayButtonColors(
      backgroundColor: Color(0xFF000000),
      textColor: Color(0xFFFFFFFF),
    ),
  );

  const VippsColor(this.palette);

  /// The resolved color palette for this Vipps theme.
  @override
  final PayButtonColors palette;
}
