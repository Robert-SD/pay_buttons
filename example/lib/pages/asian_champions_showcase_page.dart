import 'package:material_ui/material_ui.dart';
import 'package:pay_buttons/pay_buttons.dart';

import '../showcase/showcase_controls.dart';
import '../showcase/showcase_feedback.dart';
import '../showcase/showcase_page.dart';
import '../showcase/showcase_section.dart';

/// Asian market payment brands covered by the showcase.
enum AsianChampion {
  alipay('Alipay', 'China / Global'),
  wechatPay('WeChat Pay', 'China / Global'),
  paynow('PayNow', 'Singapore'),
  promptpay('PromptPay', 'Thailand'),
  upi('UPI', 'India');

  const AsianChampion(this.title, this.country);

  /// Display name of the brand.
  final String title;

  /// Primary market label.
  final String country;
}

/// Asian champions (Alipay, WeChat Pay, PayNow, PromptPay, UPI) showcase route.
class AsianChampionsShowcasePage extends StatelessWidget {
  /// Creates the Asian champions showcase page.
  const AsianChampionsShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ShowcasePage(
      title: 'Asian Champions',
      padding: EdgeInsets.all(24),
      appBarBackground: Color(0xFFC41230),
      appBarForeground: Colors.white,
      sections: <Widget>[
        AsianChampionsHeaderSection(),
        SizedBox(height: 24),
        AsianChampionsPlaygroundSection(),
        SizedBox(height: 36),
        AsianChampionsOverviewSection(),
      ],
    );
  }
}

/// Branded banner introducing the Asian market stack.
class AsianChampionsHeaderSection extends StatelessWidget {
  /// Creates the header banner section.
  const AsianChampionsHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFC41230).withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFC41230).withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFC41230),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text(
                'ASIA',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 14,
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
                  'Asian Market Leaders',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF900B22),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Vector typography and styling for Alipay, WeChat Pay, '
                  'PayNow, and PromptPay.',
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

/// Live playground for the selected Asian champion plus its brand picker.
class AsianChampionsPlaygroundSection extends StatefulWidget {
  /// Creates the playground section.
  const AsianChampionsPlaygroundSection({super.key});

  @override
  State<AsianChampionsPlaygroundSection> createState() =>
      _AsianChampionsPlaygroundSectionState();
}

class _AsianChampionsPlaygroundSectionState
    extends State<AsianChampionsPlaygroundSection> {
  AsianChampion _selectedChampion = AsianChampion.alipay;

  PayButtonVariant _variant = PayButtonVariant.responsive;
  PayButtonTextPosition _textPosition = PayButtonTextPosition.leading;
  bool _isLoading = false;
  bool _enabled = true;
  bool _fullWidth = false;
  double _height = 48.0;

  AlipayColor _alipayColor = AlipayColor.blue;
  AlipayShape _alipayShape = AlipayShape.rounded;
  String? _alipayText = 'Pay with';

  WeChatPayColor _wechatPayColor = WeChatPayColor.green;
  WeChatPayShape _wechatPayShape = WeChatPayShape.rounded;
  String? _wechatPayText = 'Pay with';

  PayNowColor _paynowColor = PayNowColor.purple;
  PayNowShape _paynowShape = PayNowShape.rounded;
  String? _paynowText = 'Pay with';

  PromptPayColor _promptpayColor = PromptPayColor.blue;
  PromptPayShape _promptpayShape = PromptPayShape.rounded;
  String? _promptpayText = 'Pay with';

  UpiColor _upiColor = UpiColor.white;
  UpiShape _upiShape = UpiShape.rounded;
  String? _upiText = 'Pay with';

  void _handlePayPress(String name) {
    ShowcaseFeedback.show(context, '$name button pressed!');
  }

  Widget _buildChampionSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: AsianChampion.values.map((AsianChampion champ) {
          final bool isSelected = champ == _selectedChampion;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text('${champ.title} (${champ.country})'),
              selected: isSelected,
              selectedColor: const Color(0xFFC41230).withValues(alpha: 0.2),
              onSelected: (bool selected) {
                if (selected) {
                  setState(() => _selectedChampion = champ);
                }
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSelectedButton() {
    switch (_selectedChampion) {
      case AsianChampion.alipay:
        return AlipayButton(
          onPressed: _enabled ? () => _handlePayPress('Alipay') : null,
          color: _alipayColor,
          shape: _alipayShape,
          text: _alipayText,
          height: _height,
          isLoading: _isLoading,
          enabled: _enabled,
          variant: _variant,
          textPosition: _textPosition,
        );
      case AsianChampion.wechatPay:
        return WeChatPayButton(
          onPressed: _enabled ? () => _handlePayPress('WeChat Pay') : null,
          color: _wechatPayColor,
          shape: _wechatPayShape,
          text: _wechatPayText,
          height: _height,
          isLoading: _isLoading,
          enabled: _enabled,
          variant: _variant,
          textPosition: _textPosition,
        );
      case AsianChampion.paynow:
        return PayNowButton(
          onPressed: _enabled ? () => _handlePayPress('PayNow') : null,
          color: _paynowColor,
          shape: _paynowShape,
          text: _paynowText,
          height: _height,
          isLoading: _isLoading,
          enabled: _enabled,
          variant: _variant,
          textPosition: _textPosition,
        );
      case AsianChampion.promptpay:
        return PromptPayButton(
          onPressed: _enabled ? () => _handlePayPress('PromptPay') : null,
          color: _promptpayColor,
          shape: _promptpayShape,
          text: _promptpayText,
          height: _height,
          isLoading: _isLoading,
          enabled: _enabled,
          variant: _variant,
          textPosition: _textPosition,
        );
      case AsianChampion.upi:
        return UpiButton(
          onPressed: _enabled ? () => _handlePayPress('UPI') : null,
          color: _upiColor,
          shape: _upiShape,
          text: _upiText,
          height: _height,
          isLoading: _isLoading,
          enabled: _enabled,
          variant: _variant,
          textPosition: _textPosition,
        );
    }
  }

  Widget _enumField<T extends Enum>({
    required String label,
    required T value,
    required List<T> items,
    required ValueChanged<T> onChanged,
  }) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: items
          .map(
            (T item) =>
                DropdownMenuItem<T>(value: item, child: Text(item.name)),
          )
          .toList(),
      onChanged: (T? selected) {
        if (selected != null) onChanged(selected);
      },
    );
  }

  Widget _textField({
    required String label,
    required String? value,
    required ValueChanged<String> onChanged,
  }) {
    return TextFormField(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      onChanged: onChanged,
    );
  }

  Widget _buildChampionSpecificControls() {
    switch (_selectedChampion) {
      case AsianChampion.alipay:
        return Column(
          children: <Widget>[
            _enumField<AlipayColor>(
              label: 'Color Theme',
              value: _alipayColor,
              items: AlipayColor.values,
              onChanged: (AlipayColor value) =>
                  setState(() => _alipayColor = value),
            ),
            const SizedBox(height: 12),
            _enumField<AlipayShape>(
              label: 'Shape',
              value: _alipayShape,
              items: AlipayShape.values,
              onChanged: (AlipayShape value) =>
                  setState(() => _alipayShape = value),
            ),
            const SizedBox(height: 12),
            _textField(
              label: 'Button Text (Empty for Logo-Only)',
              value: _alipayText,
              onChanged: (String value) => setState(() => _alipayText = value),
            ),
          ],
        );
      case AsianChampion.wechatPay:
        return Column(
          children: <Widget>[
            _enumField<WeChatPayColor>(
              label: 'Color Theme',
              value: _wechatPayColor,
              items: WeChatPayColor.values,
              onChanged: (WeChatPayColor value) =>
                  setState(() => _wechatPayColor = value),
            ),
            const SizedBox(height: 12),
            _enumField<WeChatPayShape>(
              label: 'Shape',
              value: _wechatPayShape,
              items: WeChatPayShape.values,
              onChanged: (WeChatPayShape value) =>
                  setState(() => _wechatPayShape = value),
            ),
            const SizedBox(height: 12),
            _textField(
              label: 'Button Text (Empty for Logo-Only)',
              value: _wechatPayText,
              onChanged: (String value) =>
                  setState(() => _wechatPayText = value),
            ),
          ],
        );
      case AsianChampion.paynow:
        return Column(
          children: <Widget>[
            _enumField<PayNowColor>(
              label: 'Color Theme',
              value: _paynowColor,
              items: PayNowColor.values,
              onChanged: (PayNowColor value) =>
                  setState(() => _paynowColor = value),
            ),
            const SizedBox(height: 12),
            _enumField<PayNowShape>(
              label: 'Shape',
              value: _paynowShape,
              items: PayNowShape.values,
              onChanged: (PayNowShape value) =>
                  setState(() => _paynowShape = value),
            ),
            const SizedBox(height: 12),
            _textField(
              label: 'Button Text (Empty for Logo-Only)',
              value: _paynowText,
              onChanged: (String value) => setState(() => _paynowText = value),
            ),
          ],
        );
      case AsianChampion.promptpay:
        return Column(
          children: <Widget>[
            _enumField<PromptPayColor>(
              label: 'Color Theme',
              value: _promptpayColor,
              items: PromptPayColor.values,
              onChanged: (PromptPayColor value) =>
                  setState(() => _promptpayColor = value),
            ),
            const SizedBox(height: 12),
            _enumField<PromptPayShape>(
              label: 'Shape',
              value: _promptpayShape,
              items: PromptPayShape.values,
              onChanged: (PromptPayShape value) =>
                  setState(() => _promptpayShape = value),
            ),
            const SizedBox(height: 12),
            _textField(
              label: 'Button Text (Empty for Logo-Only)',
              value: _promptpayText,
              onChanged: (String value) =>
                  setState(() => _promptpayText = value),
            ),
          ],
        );
      case AsianChampion.upi:
        return Column(
          children: <Widget>[
            _enumField<UpiColor>(
              label: 'Color',
              value: _upiColor,
              items: UpiColor.values,
              onChanged: (UpiColor value) => setState(() => _upiColor = value),
            ),
            const SizedBox(height: 12),
            _enumField<UpiShape>(
              label: 'Shape',
              value: _upiShape,
              items: UpiShape.values,
              onChanged: (UpiShape value) => setState(() => _upiShape = value),
            ),
            const SizedBox(height: 12),
            _textField(
              label: 'Button Text (Empty for Logo-Only)',
              value: _upiText,
              onChanged: (String value) => setState(() => _upiText = value),
            ),
          ],
        );
    }
  }

  Widget _buildPlaygroundControls() {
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
        _enumField<PayButtonVariant>(
          label: 'Variant',
          value: _variant,
          items: PayButtonVariant.values,
          onChanged: (PayButtonVariant value) =>
              setState(() => _variant = value),
        ),
        const SizedBox(height: 12),
        _enumField<PayButtonTextPosition>(
          label: 'Text Position',
          value: _textPosition,
          items: PayButtonTextPosition.values,
          onChanged: (PayButtonTextPosition value) =>
              setState(() => _textPosition = value),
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
        SwitchListTile(
          title: const Text('Full Width'),
          value: _fullWidth,
          onChanged: (bool value) => setState(() => _fullWidth = value),
        ),
        SwitchListTile(
          title: const Text('Loading Indicator'),
          value: _isLoading,
          onChanged: (bool value) => setState(() => _isLoading = value),
        ),
        SwitchListTile(
          title: const Text('Enabled'),
          value: _enabled,
          onChanged: (bool value) => setState(() => _enabled = value),
        ),
      ],
    );
  }

  Widget _buildPlaygroundCard() {
    return ShowcaseSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ShowcaseSectionHeader(
            title: '${_selectedChampion.title} Playground',
            icon: Icons.tune,
            iconColor: const Color(0xFFC41230),
            description:
                'Customize parameters in real-time for '
                '${_selectedChampion.title} (${_selectedChampion.country}).',
          ),
          const SizedBox(height: 24),
          ShowcasePreview(
            background: Colors.grey.shade50,
            child: SizedBox(
              width: _fullWidth ? double.infinity : null,
              child: _buildSelectedButton(),
            ),
          ),
          const SizedBox(height: 24),
          _buildPlaygroundControls(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _buildChampionSelector(),
        const SizedBox(height: 24),
        _buildPlaygroundCard(),
      ],
    );
  }
}

/// Vertical checkout stack with one default button per Asian brand.
class AsianChampionsOverviewSection extends StatelessWidget {
  /// Creates the quick checkout stack section.
  const AsianChampionsOverviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    void handlePress(String name) =>
        ShowcaseFeedback.show(context, '$name button pressed!');

    return ShowcaseSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const ShowcaseSectionHeader(
            title: 'Asian Quick Checkout Stack',
            description:
                'Sample checkout presentation showing Asian market leader '
                'payment buttons in a single responsive vertical stack.',
          ),
          const SizedBox(height: 24),
          Column(
            children: <Widget>[
              AlipayButton(
                text: 'Pay with',
                onPressed: () => handlePress('Alipay'),
              ),
              const SizedBox(height: 12),
              WeChatPayButton(
                text: 'Pay with',
                onPressed: () => handlePress('WeChat Pay'),
              ),
              const SizedBox(height: 12),
              PayNowButton(
                text: 'Pay with',
                onPressed: () => handlePress('PayNow'),
              ),
              const SizedBox(height: 12),
              PromptPayButton(
                text: 'Pay with',
                onPressed: () => handlePress('PromptPay'),
              ),
              const SizedBox(height: 12),
              UpiButton(text: 'Pay with', onPressed: () => handlePress('UPI')),
            ],
          ),
        ],
      ),
    );
  }
}
