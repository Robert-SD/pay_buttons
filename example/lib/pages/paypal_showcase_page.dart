import 'package:material_ui/material_ui.dart';
import 'package:pay_buttons/pay_buttons.dart';

import '../showcase/showcase_controls.dart';
import '../showcase/showcase_feedback.dart';
import '../showcase/showcase_page.dart';
import '../showcase/showcase_section.dart';

/// PayPal (and Pay Later) showcase route.
class PayPalShowcasePage extends StatelessWidget {
  /// Creates the PayPal showcase page.
  const PayPalShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ShowcasePage(
      title: 'PayPal Buttons Showcase',
      sections: <Widget>[
        PayPalPlaygroundSection(),
        ShowcaseDivider(),
        PayPalColorGallerySection(),
        ShowcaseDivider(),
        PayPalPayLaterSection(),
        ShowcaseDivider(),
        PayPalSizeGallerySection(),
      ],
    );
  }
}

/// Live playground: all PayPal button parameters are adjustable in place.
class PayPalPlaygroundSection extends StatefulWidget {
  /// Creates the playground section.
  const PayPalPlaygroundSection({super.key});

  @override
  State<PayPalPlaygroundSection> createState() =>
      _PayPalPlaygroundSectionState();
}

class _PayPalPlaygroundSectionState extends State<PayPalPlaygroundSection> {
  PayPalColor _color = PayPalColor.gold;
  PayPalShape _shape = PayPalShape.pill;
  String? _text = 'Checkout';
  PayButtonVariant _variant = PayButtonVariant.responsive;
  PayButtonTextPosition _textPosition = PayButtonTextPosition.leading;
  bool _isLoading = false;
  bool _enabled = true;
  bool _fullWidth = false;
  double _height = 48.0;
  double _elevation = 0.0;
  late final TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: _text);
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _handlePayPress() {
    ShowcaseFeedback.show(
      context,
      'PayPal button triggered (${_color.name}, ${_shape.name})',
      background: const Color(0xFF003087),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ShowcaseSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const ShowcaseSectionHeader(
            title: 'Interactive Playground',
            icon: Icons.tune,
            iconColor: Color(0xFF003087),
            description:
                'Customize parameters in real-time and observe '
                'behavior.',
          ),
          const SizedBox(height: 24),
          ShowcasePreview(
            background: _color == PayPalColor.white
                ? const Color(0xFF232F3E)
                : const Color(0xFFF7F9FA),
            child: PayPalButton(
              onPressed: _enabled ? _handlePayPress : null,
              isLoading: _isLoading,
              enabled: _enabled,
              color: _color,
              shape: _shape,
              text: _text,
              variant: _variant,
              textPosition: _textPosition,
              height: _height,
              width: _fullWidth ? double.infinity : null,
              elevation: _elevation,
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 12,
            children: <Widget>[
              ShowcaseDropdown<PayPalColor>(
                label: 'Color',
                value: _color,
                items: PayPalColor.values,
                onChanged: (PayPalColor value) =>
                    setState(() => _color = value),
              ),
              ShowcaseDropdown<PayPalShape>(
                label: 'Shape',
                value: _shape,
                items: PayPalShape.values,
                onChanged: (PayPalShape value) =>
                    setState(() => _shape = value),
              ),
              ShowcaseDropdown<PayButtonVariant>(
                label: 'Variant',
                value: _variant,
                items: PayButtonVariant.values,
                onChanged: (PayButtonVariant value) =>
                    setState(() => _variant = value),
              ),
              ShowcaseDropdown<PayButtonTextPosition>(
                label: 'Text Pos',
                value: _textPosition,
                items: PayButtonTextPosition.values,
                onChanged: (PayButtonTextPosition value) =>
                    setState(() => _textPosition = value),
              ),
              ShowcaseTextInput(
                label: 'Custom Text (empty = logo only)',
                controller: _textController,
                onChanged: (String value) =>
                    setState(() => _text = value.isEmpty ? null : value),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ShowcaseChipGroup(
            children: <Widget>[
              ShowcaseToggleChip(
                label: 'Loading Spinner',
                selected: _isLoading,
                onChanged: (bool value) => setState(() => _isLoading = value),
              ),
              ShowcaseToggleChip(
                label: 'Enabled',
                selected: _enabled,
                onChanged: (bool value) => setState(() => _enabled = value),
              ),
              ShowcaseToggleChip(
                label: 'Full Width',
                selected: _fullWidth,
                onChanged: (bool value) => setState(() => _fullWidth = value),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ShowcaseSlider(
            label: 'Height:',
            value: _height,
            min: 40.0,
            max: 60.0,
            divisions: 10,
            onChanged: (double value) => setState(() => _height = value),
          ),
          ShowcaseSlider(
            label: 'Elevation:',
            value: _elevation,
            min: 0.0,
            max: 8.0,
            divisions: 8,
            onChanged: (double value) => setState(() => _elevation = value),
          ),
        ],
      ),
    );
  }
}

/// Every PayPal brand color in both pill and rounded shapes.
class PayPalColorGallerySection extends StatelessWidget {
  /// Creates the color gallery.
  const PayPalColorGallerySection({super.key});

  @override
  Widget build(BuildContext context) {
    void handlePress() =>
        ShowcaseFeedback.show(context, 'PayPal button triggered (gallery)');

    return ShowcaseGallerySection(
      title: 'Brand Color Variants (Pill & Rounded)',
      description: 'Side-by-side verification of all supported color schemes.',
      children: <Widget>[
        for (final PayPalColor color in PayPalColor.values)
          ShowcaseTile(
            background: color == PayPalColor.white
                ? const Color(0xFF1E293B)
                : Colors.white,
            label: 'Color: ${color.name.toUpperCase()}',
            labelColor: color == PayPalColor.white
                ? Colors.white70
                : Colors.black87,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                PayPalButton(
                  onPressed: handlePress,
                  color: color,
                  shape: PayPalShape.pill,
                  text: 'Checkout',
                ),
                const SizedBox(height: 10),
                PayPalButton(
                  onPressed: handlePress,
                  color: color,
                  shape: PayPalShape.rounded,
                  text: 'Checkout',
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Dedicated Pay Later installment buttons.
class PayPalPayLaterSection extends StatelessWidget {
  /// Creates the Pay Later section.
  const PayPalPayLaterSection({super.key});

  @override
  Widget build(BuildContext context) {
    void handlePress() =>
        ShowcaseFeedback.show(context, 'PayPal Pay Later triggered');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'PayPal Pay Later Specialization',
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          'Dedicated installment checkout button with custom text.',
          style: TextStyle(color: Colors.grey.shade600),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 12,
          children: <Widget>[
            PayPalPayLaterButton(
              onPressed: handlePress,
              color: PayPalColor.white,
              text: 'Pay Later',
            ),
            PayPalPayLaterButton(
              onPressed: handlePress,
              color: PayPalColor.gold,
              text: 'Später bezahlen',
            ),
            PayPalPayLaterButton(
              onPressed: handlePress,
              color: PayPalColor.blue,
              text: '4x sans frais',
            ),
          ],
        ),
      ],
    );
  }
}

/// Compact monogram and logo-only size variants.
class PayPalSizeGallerySection extends StatelessWidget {
  /// Creates the size gallery.
  const PayPalSizeGallerySection({super.key});

  @override
  Widget build(BuildContext context) {
    void handlePress() =>
        ShowcaseFeedback.show(context, 'PayPal button triggered (size)');

    return ShowcaseGallerySection(
      title: 'Small & Medium Size Variants',
      description:
          'Compact monogram icon and medium logo-only size variations.',
      children: <Widget>[
        ShowcaseTile(
          label: 'Medium (Logo only)',
          child: PayPalButton(
            onPressed: handlePress,
            variant: PayButtonVariant.medium,
            width: 140,
          ),
        ),
        ShowcaseTile(
          label: 'Small / Compact (Monogram)',
          child: PayPalButton(
            onPressed: handlePress,
            variant: PayButtonVariant.compact,
            width: 52,
          ),
        ),
      ],
    );
  }
}
