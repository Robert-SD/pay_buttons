import 'package:flutter/widgets.dart';

import '../../../base/brand_color.dart';
import '../../../base/pay_button_colors.dart';

/// Supported color schemes for TWINT buttons.
enum TwintColor implements BrandColor {
  /// Sleek Black (`#000000`) background with TWINT logo.
  black(
    PayButtonColors(
      backgroundColor: Color(0xFF000000),
      textColor: Color(0xFFFFFFFF),
    ),
  ),

  /// Clean White (`#FFFFFF`) with border (`#E0E0E0`).
  white(
    PayButtonColors(
      backgroundColor: Color(0xFFFFFFFF),
      borderColor: Color(0xFFE0E0E0),
      borderWidth: 1.0,
      textColor: Color(0xFF000000),
    ),
  );

  const TwintColor(this.palette);

  /// The resolved color palette for this TWINT theme.
  @override
  final PayButtonColors palette;
}
