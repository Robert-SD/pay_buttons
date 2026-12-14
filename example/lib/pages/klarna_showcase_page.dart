import 'package:material_ui/material_ui.dart';
import 'package:pay_buttons/pay_buttons.dart';

import '../showcase/showcase_controls.dart';
import '../showcase/showcase_feedback.dart';
import '../showcase/showcase_page.dart';
import '../showcase/showcase_section.dart';

/// Klarna showcase route.
class KlarnaShowcasePage extends StatelessWidget {
  /// Creates the Klarna showcase page.
  const KlarnaShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ShowcasePage(
      title: 'Klarna Buttons Showcase',
      sections: <Widget>[
        KlarnaPlaygroundSection(),
        ShowcaseDivider(),
        KlarnaColorGallerySection(),
        ShowcaseDivider(),
        KlarnaInstallmentsSection(),
        ShowcaseDivider(),
        KlarnaSiwkSection(),
        ShowcaseDivider(),
        KlarnaSizeGallerySection(),
      ],
    );
  }
}

/// Live playground: all Klarna button parameters are adjustable in place.
class KlarnaPlaygroundSection extends StatefulWidget {
  /// Creates the playground section.
  const KlarnaPlaygroundSection({super.key});

  @override
  State<KlarnaPlaygroundSection> createState() =>
      _KlarnaPlaygroundSectionState();
}

class _KlarnaPlaygroundSectionState extends State<KlarnaPlaygroundSection> {
  KlarnaColor _color = KlarnaColor.pink;
  KlarnaShape _shape = KlarnaShape.rounded;
  String? _text = 'Pay with';
  PayButtonVariant _variant = PayButtonVariant.responsive;
  PayButtonTextPosition _textPosition = PayButtonTextPosition.trailing;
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
      'Klarna button triggered (${_color.name}, ${_shape.name})',
      background: const Color(0xFF0B051D),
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
            iconColor: Color(0xFF0B051D),
            description:
                'Customize parameters in real-time and observe '
                'behavior.',
          ),
          const SizedBox(height: 24),
          ShowcasePreview(
            background:
                _color == KlarnaColor.white || _color == KlarnaColor.offWhite
                ? const Color(0xFF1E293B)
                : const Color(0xFFF7F9FA),
            child: KlarnaButton(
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
              ShowcaseDropdown<KlarnaColor>(
                label: 'Color',
                value: _color,
                items: KlarnaColor.values,
                onChanged: (KlarnaColor value) =>
                    setState(() => _color = value),
              ),
              ShowcaseDropdown<KlarnaShape>(
                label: 'Shape',
                value: _shape,
                items: KlarnaShape.values,
                onChanged: (KlarnaShape value) =>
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

/// Every Klarna color scheme in rounded, rect and pill shapes.
class KlarnaColorGallerySection extends StatelessWidget {
  /// Creates the color gallery.
  const KlarnaColorGallerySection({super.key});

  @override
  Widget build(BuildContext context) {
    void handlePress() => ShowcaseFeedback.show(
      context,
      'Klarna button triggered (gallery)',
      background: const Color(0xFF0B051D),
    );

    return ShowcaseGallerySection(
      title: 'Klarna Color Schemes (Rounded, Rect & Pill)',
      description:
          'Side-by-side verification of all supported color themes and '
          'contour shapes.',
      children: <Widget>[
        for (final KlarnaColor color in KlarnaColor.values)
          ShowcaseTile(
            background:
                color == KlarnaColor.white || color == KlarnaColor.offWhite
                ? const Color(0xFF1E293B)
                : Colors.white,
            label: 'Color: ${color.name.toUpperCase()}',
            labelColor:
                color == KlarnaColor.white || color == KlarnaColor.offWhite
                ? Colors.white70
                : Colors.black87,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                KlarnaButton(
                  onPressed: handlePress,
                  color: color,
                  shape: KlarnaShape.rounded,
                  text: 'Pay with',
                ),
                const SizedBox(height: 10),
                KlarnaButton(
                  onPressed: handlePress,
                  color: color,
                  shape: KlarnaShape.rect,
                  text: 'Pay with',
                ),
                const SizedBox(height: 10),
                KlarnaButton(
                  onPressed: handlePress,
                  color: color,
                  shape: KlarnaShape.pill,
                  text: 'Pay with',
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Klarna custom text variations.
class KlarnaInstallmentsSection extends StatelessWidget {
  /// Creates the custom text section.
  const KlarnaInstallmentsSection({super.key});

  @override
  Widget build(BuildContext context) {
    void handlePress() => ShowcaseFeedback.show(
      context,
      'Klarna button triggered (custom text)',
      background: const Color(0xFF0B051D),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const ShowcaseSectionHeader(
          title: 'Klarna Custom Text Examples',
          description: 'Pay in 30 days, Pay in 3, and Sofort instant payment.',
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 12,
          children: <Widget>[
            KlarnaButton(onPressed: handlePress, text: 'Pay in 30 days'),
            KlarnaButton(onPressed: handlePress, text: 'In 30 Tagen bezahlen'),
            KlarnaButton(onPressed: handlePress, text: 'Pay in 3'),
            KlarnaButton(onPressed: handlePress, text: 'Sofort bezahlen'),
          ],
        ),
      ],
    );
  }
}

/// Sign in with Klarna (SIWK) responsive breakpoint variants.
class KlarnaSiwkSection extends StatelessWidget {
  /// Creates the SIWK section.
  const KlarnaSiwkSection({super.key});

  @override
  Widget build(BuildContext context) {
    void handlePress() => ShowcaseFeedback.show(
      context,
      'Klarna button triggered (SIWK)',
      background: const Color(0xFF0B051D),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const ShowcaseSectionHeader(
          title: 'Sign in with Klarna (SIWK) & Responsive Breakpoints',
          description:
              'Styled according to Klarna Identity button guidelines. '
              'Demonstrates dark/light/off-white themes and dynamic '
              'responsive width collapse.',
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: <Widget>[
            ShowcaseTile(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Text(
                    'Full Variant (Width > 200px: 335dp default)',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Displays full label: "Continue with" + Klarna logo',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 12),
                  KlarnaButton(
                    onPressed: handlePress,
                    width: 335,
                    text: 'Continue with',
                    textPosition: PayButtonTextPosition.leading,
                    color: KlarnaColor.black,
                    shape: KlarnaShape.rounded,
                  ),
                ],
              ),
            ),
            ShowcaseTile(
              background: const Color(0xFF1E293B),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Text(
                    'Medium Variant (84dp ≤ Width ≤ 200dp: 140dp)',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Auto-collapses to "Klarna." wordmark only',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                  const SizedBox(height: 12),
                  KlarnaButton(
                    onPressed: handlePress,
                    width: 140,
                    text: 'Continue with',
                    textPosition: PayButtonTextPosition.leading,
                    color: KlarnaColor.white,
                    shape: KlarnaShape.rect,
                  ),
                ],
              ),
            ),
            ShowcaseTile(
              background: const Color(0xFF1E293B),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Text(
                    'Compact Variant (Width < 84dp: 54dp)',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Auto-collapses to compact "K." monogram with dot',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                  const SizedBox(height: 12),
                  KlarnaButton(
                    onPressed: handlePress,
                    width: 54,
                    color: KlarnaColor.offWhite,
                    shape: KlarnaShape.pill,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Compact monogram and medium wordmark size variants.
class KlarnaSizeGallerySection extends StatelessWidget {
  /// Creates the size gallery.
  const KlarnaSizeGallerySection({super.key});

  @override
  Widget build(BuildContext context) {
    void handlePress() => ShowcaseFeedback.show(
      context,
      'Klarna button triggered (size)',
      background: const Color(0xFF0B051D),
    );

    return ShowcaseGallerySection(
      title: 'Small & Medium Size Variants',
      description: 'Compact monogram icon and medium wordmark size variations.',
      children: <Widget>[
        ShowcaseTile(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                'Medium (Wordmark)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
              const SizedBox(height: 8),
              KlarnaButton(
                onPressed: handlePress,
                variant: PayButtonVariant.medium,
                width: 140,
              ),
            ],
          ),
        ),
        ShowcaseTile(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                'Small / Compact (K. Monogram)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
              const SizedBox(height: 8),
              KlarnaButton(
                onPressed: handlePress,
                variant: PayButtonVariant.compact,
                width: 52,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
