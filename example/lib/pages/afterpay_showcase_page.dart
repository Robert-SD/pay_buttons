import 'package:material_ui/material_ui.dart';
import 'package:pay_buttons/pay_buttons.dart';

import '../showcase/showcase_controls.dart';
import '../showcase/showcase_feedback.dart';
import '../showcase/showcase_page.dart';
import '../showcase/showcase_section.dart';

/// Afterpay / Clearpay showcase route.
class AfterpayShowcasePage extends StatelessWidget {
  /// Creates the Afterpay showcase page.
  const AfterpayShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ShowcasePage(
      title: 'Afterpay / Clearpay Showcase',
      sections: <Widget>[
        AfterpayPlaygroundSection(),
        ShowcaseDivider(),
        AfterpayColorGallerySection(),
        ShowcaseDivider(),
        AfterpayRegionalSection(),
        ShowcaseDivider(),
        AfterpayLocalizedSection(),
        ShowcaseDivider(),
        AfterpaySizeGallerySection(),
      ],
    );
  }
}

/// Live playground: all Afterpay button parameters are adjustable in place.
class AfterpayPlaygroundSection extends StatefulWidget {
  /// Creates the playground section.
  const AfterpayPlaygroundSection({super.key});

  @override
  State<AfterpayPlaygroundSection> createState() =>
      _AfterpayPlaygroundSectionState();
}

class _AfterpayPlaygroundSectionState extends State<AfterpayPlaygroundSection> {
  AfterpayColor _color = AfterpayColor.mint;
  AfterpayShape _shape = AfterpayShape.rounded;
  AfterpayBrand _brand = AfterpayBrand.afterpay;
  String? _text = 'Buy now with';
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
      '${_brand.displayName} button triggered (${_color.name}, ${_shape.name})',
      background: const Color(0xFF000000),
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
            iconColor: Color(0xFF00C785),
            description:
                'Customize parameters in real-time and observe behavior.',
          ),
          const SizedBox(height: 24),
          ShowcasePreview(
            background: _color == AfterpayColor.white
                ? const Color(0xFF1E293B)
                : const Color(0xFFF7F9FA),
            child: AfterpayButton(
              onPressed: _enabled ? _handlePayPress : null,
              isLoading: _isLoading,
              enabled: _enabled,
              color: _color,
              shape: _shape,
              brand: _brand,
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
              ShowcaseDropdown<AfterpayColor>(
                label: 'Color',
                value: _color,
                items: AfterpayColor.values,
                onChanged: (AfterpayColor value) =>
                    setState(() => _color = value),
              ),
              ShowcaseDropdown<AfterpayShape>(
                label: 'Shape',
                value: _shape,
                items: AfterpayShape.values,
                onChanged: (AfterpayShape value) =>
                    setState(() => _shape = value),
              ),
              ShowcaseDropdown<AfterpayBrand>(
                label: 'Brand',
                value: _brand,
                items: AfterpayBrand.values,
                onChanged: (AfterpayBrand value) =>
                    setState(() => _brand = value),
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

/// Every Afterpay color in both rounded and pill shapes.
class AfterpayColorGallerySection extends StatelessWidget {
  /// Creates the color gallery.
  const AfterpayColorGallerySection({super.key});

  @override
  Widget build(BuildContext context) {
    void handlePress(AfterpayColor color, AfterpayShape shape) {
      ShowcaseFeedback.show(
        context,
        '${AfterpayBrand.afterpay.displayName} button triggered '
        '(${color.name}, ${shape.name})',
        background: const Color(0xFF000000),
      );
    }

    return ShowcaseGallerySection(
      title: 'Color Schemes (Rounded & Pill)',
      description: 'Bondi Mint, Black, and White button themes.',
      children: <Widget>[
        for (final AfterpayColor color in AfterpayColor.values)
          ShowcaseTile(
            background: color == AfterpayColor.white
                ? const Color(0xFF1E293B)
                : Colors.white,
            label: 'Color: ${color.name.toUpperCase()}',
            labelColor: color == AfterpayColor.white
                ? Colors.white70
                : Colors.black87,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                AfterpayButton(
                  onPressed: () => handlePress(color, AfterpayShape.rounded),
                  color: color,
                  shape: AfterpayShape.rounded,
                  text: 'Buy now with',
                ),
                const SizedBox(height: 10),
                AfterpayButton(
                  onPressed: () => handlePress(color, AfterpayShape.pill),
                  color: color,
                  shape: AfterpayShape.pill,
                  text: 'Buy now with',
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Afterpay and Clearpay branding side by side.
class AfterpayRegionalSection extends StatelessWidget {
  /// Creates the regional comparison section.
  const AfterpayRegionalSection({super.key});

  @override
  Widget build(BuildContext context) {
    void handlePress(AfterpayBrand brand) {
      ShowcaseFeedback.show(
        context,
        '${brand.displayName} button triggered '
        '(${AfterpayColor.mint.name}, ${AfterpayShape.rounded.name})',
        background: const Color(0xFF000000),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const ShowcaseSectionHeader(
          title: 'Regional Adaptations (Afterpay vs Clearpay)',
          description:
              'Clearpay branding is used in the UK/EU market with identical '
              'visual styling.',
        ),
        const SizedBox(height: 16),
        ShowcaseWrap(
          spacing: 16,
          runSpacing: 12,
          children: <Widget>[
            AfterpayButton(
              onPressed: () => handlePress(AfterpayBrand.afterpay),
              brand: AfterpayBrand.afterpay,
              text: 'Buy now with',
            ),
            AfterpayButton(
              onPressed: () => handlePress(AfterpayBrand.clearpay),
              brand: AfterpayBrand.clearpay,
              text: 'Buy now with',
            ),
            AfterpayButton(
              onPressed: () => handlePress(AfterpayBrand.afterpay),
              brand: AfterpayBrand.afterpay,
            ),
            AfterpayButton(
              onPressed: () => handlePress(AfterpayBrand.clearpay),
              brand: AfterpayBrand.clearpay,
            ),
          ],
        ),
      ],
    );
  }
}

/// Localized action verbs in four languages.
class AfterpayLocalizedSection extends StatelessWidget {
  /// Creates the localized copy section.
  const AfterpayLocalizedSection({super.key});

  @override
  Widget build(BuildContext context) {
    void handlePress() => ShowcaseFeedback.show(
      context,
      '${AfterpayBrand.afterpay.displayName} button triggered '
      '(${AfterpayColor.mint.name}, ${AfterpayShape.rounded.name})',
      background: const Color(0xFF000000),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const ShowcaseSectionHeader(
          title: 'Custom Action Verbs',
          description: 'Phrases in English, German, French, and Spanish.',
        ),
        const SizedBox(height: 16),
        ShowcaseWrap(
          spacing: 16,
          runSpacing: 12,
          children: <Widget>[
            AfterpayButton(onPressed: handlePress, text: 'Buy now with'),
            AfterpayButton(onPressed: handlePress, text: 'Jetzt kaufen mit'),
            AfterpayButton(onPressed: handlePress, text: 'Payer avec'),
            AfterpayButton(onPressed: handlePress, text: 'Comprar con'),
          ],
        ),
      ],
    );
  }
}

/// Compact loop mark and medium badge size variants.
class AfterpaySizeGallerySection extends StatelessWidget {
  /// Creates the size gallery.
  const AfterpaySizeGallerySection({super.key});

  @override
  Widget build(BuildContext context) {
    void handlePress() => ShowcaseFeedback.show(
      context,
      '${AfterpayBrand.afterpay.displayName} button triggered '
      '(${AfterpayColor.mint.name}, ${AfterpayShape.rounded.name})',
      background: const Color(0xFF000000),
    );

    return ShowcaseGallerySection(
      title: 'Small & Medium Size Variants',
      description: 'Compact loop mark and medium badge size variations.',
      children: <Widget>[
        ShowcaseTile(
          label: 'Medium (Badge only)',
          child: AfterpayButton(
            onPressed: handlePress,
            variant: PayButtonVariant.medium,
            width: 140,
          ),
        ),
        ShowcaseTile(
          label: 'Small / Compact (Loop mark)',
          child: AfterpayButton(
            onPressed: handlePress,
            variant: PayButtonVariant.compact,
            width: 52,
          ),
        ),
      ],
    );
  }
}
