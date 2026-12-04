import 'package:flutter/widgets.dart';

import 'pay_button_colors.dart';
import 'pay_button_loading_indicator.dart';
import 'pay_button_shape.dart';
import 'pay_button_variant.dart';

export 'brand_color.dart';
export 'brand_pay_button.dart';
export 'pay_button_loading_indicator.dart';
export 'pay_button_shape.dart';
export 'pay_button_variant.dart';

/// Abstract base class for all payment buttons in `pay_buttons`.
///
/// Specific payment buttons (such as [PayPalButton], [KlarnaButton], etc.)
/// inherit from this class to ensure consistent sizing, state handling,
/// accessibility semantics, keyboard navigation, and interactive hover/press
/// feedback without depending on Material or Cupertino libraries.
abstract class PayButton extends StatelessWidget {
  /// Creates a payment button with consistent sizing, layout, and accessibility.
  const PayButton({
    super.key,
    required this.onPressed,
    this.text,
    this.textStyle,
    this.fontFamily,
    this.fontFamilyFallback,
    this.isLoading = false,
    this.enabled = true,
    this.width,
    this.height = 48.0,
    this.borderRadius,
    this.margin,
    this.padding,
    this.elevation = 0.0,
    this.brightness,
    this.focusNode,
    this.autofocus = false,
    this.mouseCursor,
    this.loadingIndicator,
    String? semanticLabel,
    this.shape = PayButtonShape.rounded,
    this.variant = PayButtonVariant.responsive,
    this.textPosition = PayButtonTextPosition.leading,
  }) : _semanticLabel = semanticLabel;

  /// Callback executed when the button is tapped or activated via keyboard.
  ///
  /// If null, the button will be treated as non-interactive (disabled).
  final VoidCallback? onPressed;

  /// Optional custom text label displayed alongside the brand logo.
  ///
  /// Defaults to `null` which renders the brand logo alone (no text).
  final String? text;

  /// Optional custom text style override for the button label text.
  ///
  /// Merged on top of brand defaults and custom [fontFamily].
  final TextStyle? textStyle;

  /// Optional custom font family for the button label text.
  ///
  /// Overrides the brand default font family while retaining brand weight and sizing.
  final String? fontFamily;

  /// Optional custom font family fallback list.
  ///
  /// If null and [fontFamily] is null, default fallbacks are used.
  final List<String>? fontFamilyFallback;

  /// Whether to display a loading indicator in place of the button content.
  ///
  /// When true, user interactions are disabled.
  final bool isLoading;

  /// Whether the button is enabled for user interaction.
  ///
  /// When false, the button renders with disabled styling and ignores taps.
  final bool enabled;

  /// The horizontal width of the button.
  ///
  /// If null, the button takes intrinsic width or expands depending on its parent.
  /// Set to [double.infinity] for full-width buttons.
  final double? width;

  /// The height of the button. Defaults to `48.0`dp to ensure WCAG 2.1 touch target compliance.
  final double height;

  /// Optional override for the corner radius.
  ///
  /// If null, [defaultBorderRadius] derived from [shape] is used.
  final double? borderRadius;

  /// Optional outer margin around the button.
  final EdgeInsetsGeometry? margin;

  /// Optional inner padding around the button content.
  ///
  /// When null, defaults to `EdgeInsets.symmetric(horizontal: 12.0)` for
  /// medium/full layouts and `EdgeInsets.symmetric(horizontal: 4.0)` for
  /// compact layouts so text and logos never touch the button edges.
  final EdgeInsetsGeometry? padding;

  /// Elevation of the button. Defaults to `0.0` (flat) per modern payment design guidelines.
  final double elevation;

  /// Optional brightness override used to adapt default light/dark brand colors
  /// and disabled styling.
  ///
  /// When null, falls back to [MediaQuery.maybePlatformBrightnessOf] and
  /// defaults to [Brightness.light].
  final Brightness? brightness;

  /// An optional focus node to use as the focus node for keyboard navigation.
  final FocusNode? focusNode;

  /// Whether this button should request focus automatically when mounted.
  final bool autofocus;

  /// Optional mouse cursor displayed when hovering over this button on desktop/web.
  ///
  /// Defaults to [SystemMouseCursors.click] when [isInteractive] is `true`, and
  /// [SystemMouseCursors.basic] otherwise.
  final MouseCursor? mouseCursor;

  /// Optional custom widget displayed when [isLoading] is `true`.
  ///
  /// When null, renders [PayButtonLoadingIndicator] using the resolved progress color.
  final Widget? loadingIndicator;

  final String? _semanticLabel;

  /// Default accessibility label for this button if [semanticLabel] is not provided.
  @protected
  String get defaultSemanticLabel => '';

  /// Accessibility label read by screen readers.
  ///
  /// Falls back to [defaultSemanticLabel] if no custom label was supplied.
  String? get semanticLabel =>
      _semanticLabel ??
      (defaultSemanticLabel.isNotEmpty ? defaultSemanticLabel : null);

  /// The contour shape of the button. Defaults to [PayButtonShape.rounded].
  final PayButtonShape shape;

  /// The visual layout variant of the button. Defaults to [PayButtonVariant.responsive].
  final PayButtonVariant variant;

  /// The placement of [text] relative to the brand mark. Defaults to [PayButtonTextPosition.leading].
  final PayButtonTextPosition textPosition;

  /// Breakpoint width below which a [PayButtonVariant.responsive] button collapses to [PayButtonVariant.compact].
  @protected
  double get compactBreakpoint => 84.0;

  /// Breakpoint width below which a [PayButtonVariant.responsive] button collapses to [PayButtonVariant.medium].
  @protected
  double get mediumBreakpoint => 200.0;

  /// Whether the button can currently be tapped or activated.
  bool get isInteractive => enabled && !isLoading && onPressed != null;

  /// Resolves the effective [Brightness] for the given [context].
  ///
  /// Returns [brightness] if explicitly set; otherwise falls back to
  /// [MediaQuery.maybePlatformBrightnessOf] and defaults to [Brightness.light].
  @protected
  Brightness effectiveBrightness(BuildContext context) =>
      brightness ??
      MediaQuery.maybePlatformBrightnessOf(context) ??
      Brightness.light;

  /// Corner radius applied when [shape] is [PayButtonShape.rounded].
  ///
  /// Subclasses can override this to reflect official brand guidelines
  /// (e.g. 5.0 dp for Klarna, 6.0 dp for PayPal).
  @protected
  double get roundedBorderRadius => 4.0;

  /// Default corner radius resolved from [shape] and [height].
  @protected
  @visibleForTesting
  double get defaultBorderRadius => switch (shape) {
        PayButtonShape.pill => height / 2,
        PayButtonShape.rounded => roundedBorderRadius,
        PayButtonShape.rect => 0.0,
      };

  /// Horizontal spacing between the brand emblem/logo and the text label.
  @protected
  double get textGap => 8.0;

  /// Default font weight for button label typography.
  @protected
  FontWeight get labelFontWeight => FontWeight.w600;

  /// Default letter spacing for button label typography.
  @protected
  double get labelLetterSpacing => -0.1;

  /// Standard font family fallback list for this brand.
  @protected
  List<String> get defaultFontFamilyFallback => const [];

  /// Standard responsive font size scaling for button labels.
  /// Scaled proportionally to button height (0.31x) and clamped between `13.0` and `16.0`sp.
  @protected
  double get labelFontSize => (height * 0.31).clamp(13.0, 16.0);

  /// Standard responsive logo height for standard medium variant.
  /// Scaled to 0.44x button height and clamped between `18.0` and `24.0`dp.
  @protected
  double get mediumLogoHeight => (height * 0.44).clamp(18.0, 24.0);

  /// Standard responsive mark height for compact variant.
  /// Scaled to 0.48x button height and clamped between `20.0` and `26.0`dp.
  @protected
  double get compactMarkHeight => (height * 0.48).clamp(20.0, 26.0);

  Widget _wrapWithPadding(Widget child, {required bool isCompact}) {
    final effectivePadding =
        padding ?? EdgeInsets.symmetric(horizontal: isCompact ? 4.0 : 12.0);
    return Padding(
      padding: effectivePadding,
      child: child,
    );
  }

  /// Subclasses implement this method to render their branded content (logos, text, badges).
  @protected
  Widget buildButtonContent(BuildContext context) {
    switch (variant) {
      case PayButtonVariant.compact:
        return _wrapWithPadding(buildCompactContent(context), isCompact: true);
      case PayButtonVariant.medium:
        return _wrapWithPadding(buildMediumContent(context), isCompact: false);
      case PayButtonVariant.full:
        return _wrapWithPadding(buildFullContent(context), isCompact: false);
      case PayButtonVariant.responsive:
        return LayoutBuilder(
          builder: (context, constraints) {
            final availableWidth = constraints.maxWidth;
            if (availableWidth < compactBreakpoint) {
              return _wrapWithPadding(
                buildCompactContent(context),
                isCompact: true,
              );
            }
            if (availableWidth <= mediumBreakpoint ||
                text == null ||
                text!.isEmpty) {
              return _wrapWithPadding(
                buildMediumContent(context),
                isCompact: false,
              );
            }
            return _wrapWithPadding(
              buildFullContent(context),
              isCompact: false,
            );
          },
        );
    }
  }

  /// Subclasses implement this to render the compact mark, icon, or monogram.
  @protected
  Widget buildCompactContent(BuildContext context) =>
      buildMediumContent(context);

  /// Subclasses implement this to render the standard brand logo or wordmark.
  @protected
  Widget buildMediumContent(BuildContext context) => const SizedBox.shrink();

  /// Subclasses can override this to customize the logo paired with [text] in
  /// [buildFullContent] independently of [buildMediumContent].
  ///
  /// Defaults to [buildMediumContent].
  @protected
  Widget buildFullLogo(BuildContext context) => buildMediumContent(context);

  /// Subclasses implement this to render the full variant combining text and brand logo.
  @protected
  Widget buildFullContent(BuildContext context) {
    if (text == null || text!.isEmpty) {
      return buildMediumContent(context);
    }

    final logo = buildFullLogo(context);
    final colors = resolveColors(context);
    final resolvedBrightness = effectiveBrightness(context);
    final effectiveTextColor = isInteractive
        ? colors.textColor
        : colors.effectiveDisabledTextColor(resolvedBrightness);
    final effectiveTextStyle = resolveTextStyle(
      textColor: effectiveTextColor,
      fontSize: labelFontSize,
      fontWeight: labelFontWeight,
      letterSpacing: labelLetterSpacing,
      defaultFontFamilyFallback: defaultFontFamilyFallback,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final textLabel = Text(
          text!,
          style: effectiveTextStyle,
          overflow: TextOverflow.ellipsis,
        );

        // When incoming width constraints are unbounded (e.g. inside a Row or
        // horizontal scroll view), a flex child causes a RenderFlex assertion.
        // In that scenario, render the text directly at its intrinsic size.
        final Widget textWidget = constraints.hasBoundedWidth
            ? Flexible(child: textLabel)
            : textLabel;

        return Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: textPosition == PayButtonTextPosition.trailing
              ? [logo, SizedBox(width: textGap), textWidget]
              : [textWidget, SizedBox(width: textGap), logo],
        );
      },
    );
  }

  /// Subclasses implement this method to return the active color palette.
  @protected
  PayButtonColors resolveColors(BuildContext context);

  /// Resolves the effective [TextStyle] for button text labels.
  ///
  /// Combines brand-specified typographic metrics with user-configured
  /// [fontFamily], [fontFamilyFallback], and [textStyle] overrides.
  @protected
  TextStyle resolveTextStyle({
    required Color textColor,
    required double fontSize,
    required FontWeight fontWeight,
    required double letterSpacing,
    FontStyle fontStyle = FontStyle.normal,
    required List<String> defaultFontFamilyFallback,
  }) {
    final baseStyle = TextStyle(
      color: textColor,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      letterSpacing: letterSpacing,
      fontFamily: fontFamily,
      fontFamilyFallback: fontFamilyFallback ??
          (fontFamily == null ? defaultFontFamilyFallback : null),
    );
    return textStyle != null ? baseStyle.merge(textStyle) : baseStyle;
  }

  @override
  Widget build(BuildContext context) {
    final colors = resolveColors(context);
    final resolvedBrightness = effectiveBrightness(context);
    final disabledBg = colors.effectiveDisabledBackgroundColor(
      resolvedBrightness,
    );
    final disabledProgress = colors.effectiveDisabledProgressColor(
      resolvedBrightness,
    );

    final effectiveRadius = BorderRadius.circular(
      borderRadius ?? defaultBorderRadius,
    );
    final effectiveBackgroundColor =
        isInteractive ? colors.backgroundColor : disabledBg;
    final effectiveMouseCursor = mouseCursor ??
        (isInteractive ? SystemMouseCursors.click : SystemMouseCursors.basic);

    Widget content = isLoading
        ? (loadingIndicator ??
            PayButtonLoadingIndicator(
              color: isInteractive ? colors.progressColor : disabledProgress,
            ))
        : buildButtonContent(context);

    if (!isInteractive && !isLoading) {
      content = Opacity(
        opacity: 0.38,
        child: content,
      );
    }

    Widget button = SizedBox(
      height: height,
      width: width,
      child: RepaintBoundary(
        child: PhysicalModel(
          color: effectiveBackgroundColor,
          elevation: elevation,
          borderRadius: effectiveRadius,
          clipBehavior: Clip.antiAlias,
          child: DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              borderRadius: effectiveRadius,
              border: colors.borderColor != null
                  ? Border.all(
                      color: colors.borderColor!,
                      width: colors.borderWidth,
                    )
                  : null,
            ),
            child: _PayButtonSurface(
              isInteractive: isInteractive,
              onPressed: onPressed,
              focusNode: focusNode,
              autofocus: autofocus,
              mouseCursor: effectiveMouseCursor,
              splashColor: colors.effectiveSplashColor,
              highlightColor: colors.effectiveHighlightColor,
              child: Center(child: content),
            ),
          ),
        ),
      ),
    );

    if (margin != null) {
      button = Padding(padding: margin!, child: button);
    }

    return Semantics(
      button: true,
      enabled: isInteractive,
      label: semanticLabel,
      liveRegion: isLoading,
      excludeSemantics: true,
      child: button,
    );
  }
}

class _PayButtonSurface extends StatefulWidget {
  const _PayButtonSurface({
    required this.isInteractive,
    required this.onPressed,
    required this.focusNode,
    required this.autofocus,
    required this.mouseCursor,
    required this.splashColor,
    required this.highlightColor,
    required this.child,
  });

  final bool isInteractive;
  final VoidCallback? onPressed;
  final FocusNode? focusNode;
  final bool autofocus;
  final MouseCursor mouseCursor;
  final Color splashColor;
  final Color highlightColor;
  final Widget child;

  @override
  State<_PayButtonSurface> createState() => _PayButtonSurfaceState();
}

class _PayButtonSurfaceState extends State<_PayButtonSurface> {
  bool _isPressed = false;
  bool _isHovered = false;
  bool _isFocused = false;

  static const Color _transparent = Color(0x00000000);

  void _setPressed(bool value) {
    if (_isPressed != value) {
      setState(() => _isPressed = value);
    }
  }

  @override
  void didUpdateWidget(_PayButtonSurface oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.isInteractive && (_isPressed || _isHovered || _isFocused)) {
      _isPressed = false;
      _isHovered = false;
      _isFocused = false;
    }
  }

  void _handleActivate(Intent _) {
    if (widget.isInteractive) {
      widget.onPressed?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color overlayColor;
    if (!widget.isInteractive) {
      overlayColor = _transparent;
    } else if (_isPressed) {
      overlayColor = widget.splashColor;
    } else if (_isHovered || _isFocused) {
      overlayColor = widget.highlightColor;
    } else {
      overlayColor = _transparent;
    }

    return FocusableActionDetector(
      enabled: widget.isInteractive,
      focusNode: widget.focusNode,
      autofocus: widget.autofocus,
      mouseCursor: widget.mouseCursor,
      actions: <Type, Action<Intent>>{
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: _handleActivate,
        ),
        ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(
          onInvoke: _handleActivate,
        ),
      },
      onShowHoverHighlight: (hovered) {
        if (_isHovered != hovered) {
          setState(() => _isHovered = hovered);
        }
      },
      onShowFocusHighlight: (focused) {
        if (_isFocused != focused) {
          setState(() => _isFocused = focused);
        }
      },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.isInteractive ? widget.onPressed : null,
        onTapDown: widget.isInteractive ? (_) => _setPressed(true) : null,
        onTapUp: widget.isInteractive ? (_) => _setPressed(false) : null,
        onTapCancel: widget.isInteractive ? () => _setPressed(false) : null,
        child: Stack(
          fit: StackFit.passthrough,
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 100),
                color: overlayColor,
              ),
            ),
            RepaintBoundary(child: widget.child),
          ],
        ),
      ),
    );
  }
}
