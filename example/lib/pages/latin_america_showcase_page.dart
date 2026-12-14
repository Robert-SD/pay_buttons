import 'package:material_ui/material_ui.dart';
import 'package:pay_buttons/pay_buttons.dart';

import '../showcase/showcase_controls.dart';
import '../showcase/showcase_feedback.dart';
import '../showcase/showcase_page.dart';
import '../showcase/showcase_section.dart';

/// Latin American payment champions supported by the showcase.
enum LatinChampion {
  /// Pix instant payments, supported in Brazil.
  pix('Pix', 'Brazil'),

  /// OXXO cash payments, supported in Mexico.
  oxxo('OXXO', 'Mexico'),

  /// Boleto Bancário bank slips, supported in Brazil.
  boleto('Boleto Bancário', 'Brazil');

  const LatinChampion(this.title, this.country);

  /// Display name of the champion.
  final String title;

  /// Country label rendered next to [title].
  final String country;
}

/// Latin American (Pix, OXXO, Boleto Bancário) showcase route.
class LatinAmericaShowcasePage extends StatelessWidget {
  /// Creates the Latin American showcase page.
  const LatinAmericaShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ShowcasePage(
      title: 'Latin American Champions',
      padding: EdgeInsets.all(24),
      appBarBackground: Color(0xFF00A859),
      appBarForeground: Colors.white,
      sections: <Widget>[
        LatinAmericaHeaderSection(),
        SizedBox(height: 24),
        LatinAmericaPlaygroundSection(),
        SizedBox(height: 36),
        LatinAmericaChampionsOverviewSection(),
      ],
    );
  }
}

/// Brand banner shown at the top of the Latin American route.
class LatinAmericaHeaderSection extends StatelessWidget {
  /// Creates the header section.
  const LatinAmericaHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF00A859).withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF00A859).withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFF00A859),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text(
                'LAT',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Latin American Market Leaders',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF00753E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Vector typography and styling for Pix, OXXO, and '
                  'Boleto Bancário.',
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Champion selector plus live playground, sharing one selection state.
class LatinAmericaPlaygroundSection extends StatefulWidget {
  /// Creates the playground section.
  const LatinAmericaPlaygroundSection({super.key});

  @override
  State<LatinAmericaPlaygroundSection> createState() =>
      _LatinAmericaPlaygroundSectionState();
}

class _LatinAmericaPlaygroundSectionState
    extends State<LatinAmericaPlaygroundSection> {
  LatinChampion _selectedChampion = LatinChampion.pix;

  PayButtonVariant _variant = PayButtonVariant.responsive;
  PayButtonTextPosition _textPosition = PayButtonTextPosition.leading;
  bool _isLoading = false;
  bool _enabled = true;
  bool _fullWidth = false;
  double _height = 48.0;

  PixColor _pixColor = PixColor.teal;
  PixShape _pixShape = PixShape.rounded;
  late final TextEditingController _pixTextController;

  OxxoColor _oxxoColor = OxxoColor.red;
  OxxoShape _oxxoShape = OxxoShape.rounded;
  late final TextEditingController _oxxoTextController;

  BoletoColor _boletoColor = BoletoColor.white;
  BoletoShape _boletoShape = BoletoShape.rounded;
  late final TextEditingController _boletoTextController;

  @override
  void initState() {
    super.initState();
    _pixTextController = TextEditingController(text: 'Pagar com');
    _oxxoTextController = TextEditingController(text: 'Pagar con');
    _boletoTextController = TextEditingController(text: 'Pagar via');
  }

  @override
  void dispose() {
    _pixTextController.dispose();
    _oxxoTextController.dispose();
    _boletoTextController.dispose();
    super.dispose();
  }

  void _handlePayPress(String name) {
    ShowcaseFeedback.show(context, '$name button pressed!');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _ChampionSelectorRow(
          selected: _selectedChampion,
          onSelected: (LatinChampion champion) =>
              setState(() => _selectedChampion = champion),
        ),
        const SizedBox(height: 24),
        ShowcaseSectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              ShowcaseSectionHeader(
                title: '${_selectedChampion.title} Playground',
                icon: Icons.tune,
                iconColor: const Color(0xFF00A859),
                description:
                    'Customize parameters in real-time for '
                    '${_selectedChampion.title} (${_selectedChampion.country}).',
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ShowcasePreview(
                  background: Colors.grey.shade50,
                  child: SizedBox(
                    width: _fullWidth ? double.infinity : null,
                    child: _buildSelectedButton(),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildControls(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSelectedButton() {
    switch (_selectedChampion) {
      case LatinChampion.pix:
        return PixButton(
          onPressed: _enabled ? () => _handlePayPress('Pix') : null,
          color: _pixColor,
          shape: _pixShape,
          text: _pixTextController.text,
          height: _height,
          isLoading: _isLoading,
          enabled: _enabled,
          variant: _variant,
          textPosition: _textPosition,
        );
      case LatinChampion.oxxo:
        return OxxoButton(
          onPressed: _enabled ? () => _handlePayPress('OXXO') : null,
          color: _oxxoColor,
          shape: _oxxoShape,
          text: _oxxoTextController.text,
          height: _height,
          isLoading: _isLoading,
          enabled: _enabled,
          variant: _variant,
          textPosition: _textPosition,
        );
      case LatinChampion.boleto:
        return BoletoButton(
          onPressed: _enabled ? () => _handlePayPress('Boleto') : null,
          color: _boletoColor,
          shape: _boletoShape,
          text: _boletoTextController.text,
          height: _height,
          isLoading: _isLoading,
          enabled: _enabled,
          variant: _variant,
          textPosition: _textPosition,
        );
    }
  }

  Widget _buildControls() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Divider(),
        const SizedBox(height: 12),
        const Text(
          'Specific Parameters',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 12),
        _buildChampionSpecificControls(),
        const SizedBox(height: 16),
        const Divider(),
        const SizedBox(height: 12),
        const Text(
          'Common Layout Parameters',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 16,
          runSpacing: 12,
          children: <Widget>[
            ShowcaseDropdown<PayButtonVariant>(
              label: 'Variant',
              value: _variant,
              items: PayButtonVariant.values,
              onChanged: (PayButtonVariant value) =>
                  setState(() => _variant = value),
            ),
            ShowcaseDropdown<PayButtonTextPosition>(
              label: 'Text Position',
              value: _textPosition,
              items: PayButtonTextPosition.values,
              onChanged: (PayButtonTextPosition value) =>
                  setState(() => _textPosition = value),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ShowcaseSlider(
          label: 'Height:',
          value: _height,
          min: 36,
          max: 64,
          divisions: 28,
          onChanged: (double value) => setState(() => _height = value),
        ),
        const SizedBox(height: 8),
        ShowcaseChipGroup(
          children: <Widget>[
            ShowcaseToggleChip(
              label: 'Full Width',
              selected: _fullWidth,
              onChanged: (bool value) => setState(() => _fullWidth = value),
            ),
            ShowcaseToggleChip(
              label: 'Loading Indicator',
              selected: _isLoading,
              onChanged: (bool value) => setState(() => _isLoading = value),
            ),
            ShowcaseToggleChip(
              label: 'Enabled',
              selected: _enabled,
              onChanged: (bool value) => setState(() => _enabled = value),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildChampionSpecificControls() {
    switch (_selectedChampion) {
      case LatinChampion.pix:
        return Wrap(
          spacing: 16,
          runSpacing: 12,
          children: <Widget>[
            ShowcaseDropdown<PixColor>(
              label: 'Color Theme',
              value: _pixColor,
              items: PixColor.values,
              onChanged: (PixColor value) => setState(() => _pixColor = value),
            ),
            ShowcaseDropdown<PixShape>(
              label: 'Shape',
              value: _pixShape,
              items: PixShape.values,
              onChanged: (PixShape value) => setState(() => _pixShape = value),
            ),
            ShowcaseTextInput(
              label: 'Button Text (Empty for Logo-Only)',
              controller: _pixTextController,
              width: 260,
              onChanged: (String value) => setState(() {}),
            ),
          ],
        );
      case LatinChampion.oxxo:
        return Wrap(
          spacing: 16,
          runSpacing: 12,
          children: <Widget>[
            ShowcaseDropdown<OxxoColor>(
              label: 'Color Theme',
              value: _oxxoColor,
              items: OxxoColor.values,
              onChanged: (OxxoColor value) =>
                  setState(() => _oxxoColor = value),
            ),
            ShowcaseDropdown<OxxoShape>(
              label: 'Shape',
              value: _oxxoShape,
              items: OxxoShape.values,
              onChanged: (OxxoShape value) =>
                  setState(() => _oxxoShape = value),
            ),
            ShowcaseTextInput(
              label: 'Button Text (Empty for Logo-Only)',
              controller: _oxxoTextController,
              width: 260,
              onChanged: (String value) => setState(() {}),
            ),
          ],
        );
      case LatinChampion.boleto:
        return Wrap(
          spacing: 16,
          runSpacing: 12,
          children: <Widget>[
            ShowcaseDropdown<BoletoColor>(
              label: 'Color Theme',
              value: _boletoColor,
              items: BoletoColor.values,
              onChanged: (BoletoColor value) =>
                  setState(() => _boletoColor = value),
            ),
            ShowcaseDropdown<BoletoShape>(
              label: 'Shape',
              value: _boletoShape,
              items: BoletoShape.values,
              onChanged: (BoletoShape value) =>
                  setState(() => _boletoShape = value),
            ),
            ShowcaseTextInput(
              label: 'Button Text (Empty for Logo-Only)',
              controller: _boletoTextController,
              width: 260,
              onChanged: (String value) => setState(() {}),
            ),
          ],
        );
    }
  }
}

/// Horizontal champion chooser wired to the playground state.
class _ChampionSelectorRow extends StatelessWidget {
  const _ChampionSelectorRow({
    required this.selected,
    required this.onSelected,
  });

  final LatinChampion selected;
  final ValueChanged<LatinChampion> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: <Widget>[
          for (final LatinChampion champion in LatinChampion.values)
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: ChoiceChip(
                label: Text('${champion.title} (${champion.country})'),
                selected: champion == selected,
                selectedColor: const Color(0xFF00A859).withValues(alpha: 0.2),
                onSelected: (bool value) {
                  if (value) {
                    onSelected(champion);
                  }
                },
              ),
            ),
        ],
      ),
    );
  }
}

/// Sample checkout stack presenting every Latin payment button.
class LatinAmericaChampionsOverviewSection extends StatelessWidget {
  /// Creates the overview section.
  const LatinAmericaChampionsOverviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    void handlePress(String name) =>
        ShowcaseFeedback.show(context, '$name button pressed!');

    return ShowcaseSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const ShowcaseSectionHeader(
            title: 'Latin American Quick Checkout Stack',
            description:
                'Sample checkout presentation showing all Latin payment '
                'buttons in a single responsive vertical stack.',
          ),
          const SizedBox(height: 24),
          Column(
            children: <Widget>[
              PixButton(text: 'Pagar com', onPressed: () => handlePress('Pix')),
              const SizedBox(height: 12),
              OxxoButton(
                text: 'Pagar con',
                onPressed: () => handlePress('OXXO'),
              ),
              const SizedBox(height: 12),
              BoletoButton(
                text: 'Pagar via',
                onPressed: () => handlePress('Boleto Bancário'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
