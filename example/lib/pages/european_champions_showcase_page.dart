import 'package:material_ui/material_ui.dart';
import 'package:pay_buttons/pay_buttons.dart';

import '../showcase/showcase_feedback.dart';
import '../showcase/showcase_page.dart';
import '../showcase/showcase_section.dart';

enum RegionalChampion {
  wero('Wero', 'Europe'),
  twint('TWINT', 'Switzerland'),
  blik('BLIK', 'Poland'),
  ideal('iDEAL', 'Netherlands'),
  bancontact('Bancontact', 'Belgium'),
  bizum('Bizum', 'Spain'),
  vipps('Vipps', 'Norway');

  const RegionalChampion(this.title, this.country);
  final String title;
  final String country;
}

/// European regional champions showcase route.
class EuropeanChampionsShowcasePage extends StatefulWidget {
  /// Creates the European regional champions showcase page.
  const EuropeanChampionsShowcasePage({
    super.key,
    this.initialChampion = RegionalChampion.wero,
  });

  /// Champion preselected in the playground.
  final RegionalChampion initialChampion;

  @override
  State<EuropeanChampionsShowcasePage> createState() =>
      _EuropeanChampionsShowcasePageState();
}

class _EuropeanChampionsShowcasePageState
    extends State<EuropeanChampionsShowcasePage> {
  late final ValueNotifier<RegionalChampion> _selection =
      ValueNotifier<RegionalChampion>(widget.initialChampion);

  @override
  void dispose() {
    _selection.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChampionSelectionScope(
      selection: _selection,
      child: ShowcasePage(
        title: 'European Regional Champions',
        padding: const EdgeInsets.all(20),
        sections: <Widget>[
          const EuropeanQuickOverviewSection(),
          const SizedBox(height: 28),
          const Divider(),
          const SizedBox(height: 20),
          EuropeanPlaygroundSection(initialChampion: widget.initialChampion),
          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 24),
          const EuropeanGallerySection(),
          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 24),
          const EuropeanSizeGallerySection(),
        ],
      ),
    );
  }
}

/// Shares the selected regional champion with every section of the route.
class ChampionSelectionScope
    extends InheritedNotifier<ValueNotifier<RegionalChampion>> {
  /// Creates the scope.
  const ChampionSelectionScope({
    required ValueNotifier<RegionalChampion> selection,
    required super.child,
    super.key,
  }) : super(notifier: selection);

  /// Current selection, and registers the caller for updates.
  static ValueNotifier<RegionalChampion> of(BuildContext context) {
    final ChampionSelectionScope? scope = context
        .dependOnInheritedWidgetOfExactType<ChampionSelectionScope>();
    assert(
      scope != null,
      'ChampionSelectionScope is missing above this widget',
    );
    return scope!.notifier!;
  }
}

/// Quick overview card with the default button of every regional champion.
class EuropeanQuickOverviewSection extends StatelessWidget {
  /// Creates the quick overview section.
  const EuropeanQuickOverviewSection({super.key});

  void _handlePayPress(BuildContext context, String name) {
    ShowcaseFeedback.show(
      context,
      '$name payment action triggered!',
      background: const Color(0xFF1E293B),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ShowcaseSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const ShowcaseSectionHeader(
            title: 'Top European Payment Methods',
            icon: Icons.public,
            iconColor: Color(0xFF003399),
            description:
                'Hyper-local payment systems dominating e-commerce checkout '
                'across European national markets.',
          ),
          const SizedBox(height: 20),
          ShowcaseWrap(
            spacing: 12,
            runSpacing: 12,
            children: <Widget>[
              WeroButton(
                text: 'Pay with',
                onPressed: () => _handlePayPress(context, 'Wero'),
              ),
              TwintButton(
                text: 'Bezahlen mit',
                onPressed: () => _handlePayPress(context, 'TWINT'),
              ),
              BlikButton(
                text: 'Zapłać z',
                onPressed: () => _handlePayPress(context, 'BLIK'),
              ),
              IdealButton(
                text: 'Betaal met',
                onPressed: () => _handlePayPress(context, 'iDEAL'),
              ),
              BancontactButton(
                text: 'Betaal met',
                onPressed: () => _handlePayPress(context, 'Bancontact'),
              ),
              BizumButton(
                text: 'Pagar con',
                onPressed: () => _handlePayPress(context, 'Bizum'),
              ),
              VippsButton(
                text: 'Betal med',
                onPressed: () => _handlePayPress(context, 'Vipps'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Live playground for every regional champion button parameter.
class EuropeanPlaygroundSection extends StatefulWidget {
  /// Creates the playground section.
  const EuropeanPlaygroundSection({required this.initialChampion, super.key});

  /// Champion preselected when the section mounts.
  final RegionalChampion initialChampion;

  @override
  State<EuropeanPlaygroundSection> createState() =>
      _EuropeanPlaygroundSectionState();
}

class _EuropeanPlaygroundSectionState extends State<EuropeanPlaygroundSection> {
  late RegionalChampion _selectedChampion = widget.initialChampion;

  void _selectChampion(RegionalChampion champion) {
    setState(() => _selectedChampion = champion);
    ChampionSelectionScope.of(context).value = champion;
  }

  PayButtonVariant _variant = PayButtonVariant.responsive;
  PayButtonTextPosition _textPosition = PayButtonTextPosition.leading;
  bool _isLoading = false;
  bool _enabled = true;
  bool _fullWidth = false;
  double _height = 48.0;

  WeroColor _weroColor = WeroColor.yellow;
  WeroShape _weroShape = WeroShape.rounded;
  String? _weroText = 'Pay with';

  TwintColor _twintColor = TwintColor.black;
  TwintShape _twintShape = TwintShape.rounded;
  String? _twintText = 'Bezahlen mit';

  IdealColor _idealColor = IdealColor.yellow;
  IdealShape _idealShape = IdealShape.rounded;
  String? _idealText = 'Betaal met';

  BlikColor _blikColor = BlikColor.black;
  BlikShape _blikShape = BlikShape.rounded;
  String? _blikText = 'Zapłać z';

  BancontactColor _bancontactColor = BancontactColor.white;
  BancontactShape _bancontactShape = BancontactShape.rounded;
  String? _bancontactText = 'Betaal met';

  BizumColor _bizumColor = BizumColor.white;
  BizumShape _bizumShape = BizumShape.rounded;
  String? _bizumText = 'Pagar con';

  VippsColor _vippsColor = VippsColor.orange;
  VippsShape _vippsShape = VippsShape.rounded;
  String? _vippsText = 'Betal med';

  late final TextEditingController _weroTextController;
  late final TextEditingController _twintTextController;
  late final TextEditingController _idealTextController;
  late final TextEditingController _blikTextController;
  late final TextEditingController _bancontactTextController;
  late final TextEditingController _bizumTextController;
  late final TextEditingController _vippsTextController;

  @override
  void initState() {
    super.initState();
    _weroTextController = TextEditingController(text: _weroText);
    _twintTextController = TextEditingController(text: _twintText);
    _idealTextController = TextEditingController(text: _idealText);
    _blikTextController = TextEditingController(text: _blikText);
    _bancontactTextController = TextEditingController(text: _bancontactText);
    _bizumTextController = TextEditingController(text: _bizumText);
    _vippsTextController = TextEditingController(text: _vippsText);
  }

  @override
  void dispose() {
    _weroTextController.dispose();
    _twintTextController.dispose();
    _idealTextController.dispose();
    _blikTextController.dispose();
    _bancontactTextController.dispose();
    _bizumTextController.dispose();
    _vippsTextController.dispose();
    super.dispose();
  }

  void _handlePayPress(String name) {
    ShowcaseFeedback.show(
      context,
      '$name payment action triggered!',
      background: const Color(0xFF1E293B),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _buildChampionSelector(),
        const SizedBox(height: 20),
        ShowcaseSectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              ShowcaseSectionHeader(
                title: '${_selectedChampion.title} Playground',
                icon: Icons.tune,
                iconColor: const Color(0xFF003399),
                description:
                    'Customize parameters in real-time for '
                    '${_selectedChampion.title} (${_selectedChampion.country}).',
              ),
              const SizedBox(height: 24),
              ShowcasePreview(
                background: _resolvePreviewBackground(),
                child: _buildSelectedButton(),
              ),
              const SizedBox(height: 24),
              ..._buildChampionControls(),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 16),
              Text(
                'Common Controls',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _buildDropdown<PayButtonVariant>(
                label: 'Variant',
                value: _variant,
                items: PayButtonVariant.values,
                onChanged: (v) => setState(() => _variant = v!),
              ),
              const SizedBox(height: 8),
              _buildDropdown<PayButtonTextPosition>(
                label: 'Text Pos',
                value: _textPosition,
                items: PayButtonTextPosition.values,
                onChanged: (p) => setState(() => _textPosition = p!),
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                title: const Text('Is Loading State'),
                subtitle: const Text('Shows indeterminate progress indicator'),
                value: _isLoading,
                onChanged: (val) => setState(() => _isLoading = val),
              ),
              SwitchListTile(
                title: const Text('Enabled State'),
                subtitle: const Text(
                  'Toggles button interactivity and opacity',
                ),
                value: _enabled,
                onChanged: (val) => setState(() => _enabled = val),
              ),
              SwitchListTile(
                title: const Text('Full Width'),
                subtitle: const Text(
                  'Expands button to fill available horizontal space',
                ),
                value: _fullWidth,
                onChanged: (val) => setState(() => _fullWidth = val),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Row(
                  children: <Widget>[
                    Text('Height: ${_height.toStringAsFixed(0)} dp'),
                    Expanded(
                      child: Slider(
                        min: 36.0,
                        max: 64.0,
                        divisions: 7,
                        value: _height,
                        onChanged: (val) => setState(() => _height = val),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChampionSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: RegionalChampion.values.map((champ) {
          final isSelected = champ == _selectedChampion;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text('${champ.title} (${champ.country})'),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  _selectChampion(champ);
                }
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Color _resolvePreviewBackground() {
    switch (_selectedChampion) {
      case RegionalChampion.wero:
        return _weroColor == WeroColor.black
            ? const Color(0xFF1E293B)
            : const Color(0xFFF8FAFC);
      case RegionalChampion.twint:
        return _twintColor == TwintColor.white
            ? const Color(0xFF1E293B)
            : const Color(0xFFF8FAFC);
      case RegionalChampion.ideal:
        return _idealColor == IdealColor.white
            ? const Color(0xFFF8FAFC)
            : const Color(0xFFF8FAFC);
      case RegionalChampion.blik:
        return _blikColor == BlikColor.white
            ? const Color(0xFF1E293B)
            : const Color(0xFFF8FAFC);
      case RegionalChampion.bancontact:
        return _bancontactColor == BancontactColor.white
            ? const Color(0xFFF8FAFC)
            : const Color(0xFF1E293B);
      case RegionalChampion.bizum:
        return _bizumColor == BizumColor.white
            ? const Color(0xFFF8FAFC)
            : const Color(0xFFF8FAFC);
      case RegionalChampion.vipps:
        return _vippsColor == VippsColor.white
            ? const Color(0xFF1E293B)
            : const Color(0xFFF8FAFC);
    }
  }

  Widget _buildSelectedButton() {
    final width = _fullWidth ? double.infinity : null;
    void onPressed() => _handlePayPress(_selectedChampion.title);

    switch (_selectedChampion) {
      case RegionalChampion.wero:
        return WeroButton(
          onPressed: onPressed,
          color: _weroColor,
          shape: _weroShape,
          text: _weroText,
          variant: _variant,
          textPosition: _textPosition,
          isLoading: _isLoading,
          enabled: _enabled,
          width: width,
          height: _height,
        );
      case RegionalChampion.twint:
        return TwintButton(
          onPressed: onPressed,
          color: _twintColor,
          shape: _twintShape,
          text: _twintText,
          variant: _variant,
          textPosition: _textPosition,
          isLoading: _isLoading,
          enabled: _enabled,
          width: width,
          height: _height,
        );
      case RegionalChampion.ideal:
        return IdealButton(
          onPressed: onPressed,
          color: _idealColor,
          shape: _idealShape,
          text: _idealText,
          variant: _variant,
          textPosition: _textPosition,
          isLoading: _isLoading,
          enabled: _enabled,
          width: width,
          height: _height,
        );
      case RegionalChampion.blik:
        return BlikButton(
          onPressed: onPressed,
          color: _blikColor,
          shape: _blikShape,
          text: _blikText,
          variant: _variant,
          textPosition: _textPosition,
          isLoading: _isLoading,
          enabled: _enabled,
          width: width,
          height: _height,
        );
      case RegionalChampion.bancontact:
        return BancontactButton(
          onPressed: onPressed,
          color: _bancontactColor,
          shape: _bancontactShape,
          text: _bancontactText,
          variant: _variant,
          textPosition: _textPosition,
          isLoading: _isLoading,
          enabled: _enabled,
          width: width,
          height: _height,
        );
      case RegionalChampion.bizum:
        return BizumButton(
          onPressed: onPressed,
          color: _bizumColor,
          shape: _bizumShape,
          text: _bizumText,
          variant: _variant,
          textPosition: _textPosition,
          isLoading: _isLoading,
          enabled: _enabled,
          width: width,
          height: _height,
        );
      case RegionalChampion.vipps:
        return VippsButton(
          onPressed: onPressed,
          color: _vippsColor,
          shape: _vippsShape,
          text: _vippsText,
          variant: _variant,
          textPosition: _textPosition,
          isLoading: _isLoading,
          enabled: _enabled,
          width: width,
          height: _height,
        );
    }
  }

  List<Widget> _buildChampionControls() {
    switch (_selectedChampion) {
      case RegionalChampion.wero:
        return <Widget>[
          _buildDropdown<WeroColor>(
            label: 'Color Palette',
            value: _weroColor,
            items: WeroColor.values,
            onChanged: (c) => setState(() => _weroColor = c!),
          ),
          const SizedBox(height: 12),
          _buildDropdown<WeroShape>(
            label: 'Shape',
            value: _weroShape,
            items: WeroShape.values,
            onChanged: (s) => setState(() => _weroShape = s!),
          ),
          const SizedBox(height: 12),
          _buildTextInput(
            'Custom Text',
            _weroTextController,
            (t) => setState(() => _weroText = t),
          ),
        ];

      case RegionalChampion.twint:
        return <Widget>[
          _buildDropdown<TwintColor>(
            label: 'Color Palette',
            value: _twintColor,
            items: TwintColor.values,
            onChanged: (c) => setState(() => _twintColor = c!),
          ),
          const SizedBox(height: 12),
          _buildDropdown<TwintShape>(
            label: 'Shape',
            value: _twintShape,
            items: TwintShape.values,
            onChanged: (s) => setState(() => _twintShape = s!),
          ),
          const SizedBox(height: 12),
          _buildTextInput(
            'Custom Text',
            _twintTextController,
            (t) => setState(() => _twintText = t),
          ),
        ];

      case RegionalChampion.ideal:
        return <Widget>[
          _buildDropdown<IdealColor>(
            label: 'Color Palette',
            value: _idealColor,
            items: IdealColor.values,
            onChanged: (c) => setState(() => _idealColor = c!),
          ),
          const SizedBox(height: 12),
          _buildDropdown<IdealShape>(
            label: 'Shape',
            value: _idealShape,
            items: IdealShape.values,
            onChanged: (s) => setState(() => _idealShape = s!),
          ),
          const SizedBox(height: 12),
          _buildTextInput(
            'Custom Text',
            _idealTextController,
            (t) => setState(() => _idealText = t),
          ),
        ];

      case RegionalChampion.blik:
        return <Widget>[
          _buildDropdown<BlikColor>(
            label: 'Color Palette',
            value: _blikColor,
            items: BlikColor.values,
            onChanged: (c) => setState(() => _blikColor = c!),
          ),
          const SizedBox(height: 12),
          _buildDropdown<BlikShape>(
            label: 'Shape',
            value: _blikShape,
            items: BlikShape.values,
            onChanged: (s) => setState(() => _blikShape = s!),
          ),
          const SizedBox(height: 12),
          _buildTextInput(
            'Custom Text',
            _blikTextController,
            (t) => setState(() => _blikText = t),
          ),
        ];

      case RegionalChampion.bancontact:
        return <Widget>[
          _buildDropdown<BancontactColor>(
            label: 'Color Palette',
            value: _bancontactColor,
            items: BancontactColor.values,
            onChanged: (c) => setState(() => _bancontactColor = c!),
          ),
          const SizedBox(height: 12),
          _buildDropdown<BancontactShape>(
            label: 'Shape',
            value: _bancontactShape,
            items: BancontactShape.values,
            onChanged: (s) => setState(() => _bancontactShape = s!),
          ),
          const SizedBox(height: 12),
          _buildTextInput(
            'Custom Text',
            _bancontactTextController,
            (t) => setState(() => _bancontactText = t),
          ),
        ];

      case RegionalChampion.bizum:
        return <Widget>[
          _buildDropdown<BizumColor>(
            label: 'Color Palette',
            value: _bizumColor,
            items: BizumColor.values,
            onChanged: (c) => setState(() => _bizumColor = c!),
          ),
          const SizedBox(height: 12),
          _buildDropdown<BizumShape>(
            label: 'Shape',
            value: _bizumShape,
            items: BizumShape.values,
            onChanged: (s) => setState(() => _bizumShape = s!),
          ),
          const SizedBox(height: 12),
          _buildTextInput(
            'Custom Text',
            _bizumTextController,
            (t) => setState(() => _bizumText = t),
          ),
        ];

      case RegionalChampion.vipps:
        return <Widget>[
          _buildDropdown<VippsColor>(
            label: 'Color Palette',
            value: _vippsColor,
            items: VippsColor.values,
            onChanged: (c) => setState(() => _vippsColor = c!),
          ),
          const SizedBox(height: 12),
          _buildDropdown<VippsShape>(
            label: 'Shape',
            value: _vippsShape,
            items: VippsShape.values,
            onChanged: (s) => setState(() => _vippsShape = s!),
          ),
          const SizedBox(height: 12),
          _buildTextInput(
            'Custom Text',
            _vippsTextController,
            (t) => setState(() => _vippsText = t),
          ),
        ];
    }
  }

  Widget _buildTextInput(
    String label,
    TextEditingController controller,
    ValueChanged<String?> onChanged,
  ) {
    return Row(
      children: <Widget>[
        SizedBox(
          width: 140,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
        Expanded(
          child: TextField(
            decoration: const InputDecoration(
              hintText: 'Leave empty for logo only',
              isDense: true,
            ),
            controller: controller,
            onChanged: (val) => onChanged(val.isEmpty ? null : val),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown<T>({
    required String label,
    required T value,
    required List<T> items,
    required ValueChanged<T?> onChanged,
  }) {
    return Row(
      children: <Widget>[
        SizedBox(
          width: 140,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
        Expanded(
          child: DropdownButton<T>(
            value: value,
            isExpanded: true,
            underline: Container(height: 1, color: Colors.grey.shade400),
            items: items.map((T item) {
              final text = item is Enum ? item.name : item.toString();
              return DropdownMenuItem<T>(value: item, child: Text(text));
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

/// Visual matrix for every regional champion across its colors and shapes.
class EuropeanGallerySection extends StatelessWidget {
  /// Creates the champion gallery section.
  const EuropeanGallerySection({super.key});

  @override
  Widget build(BuildContext context) {
    final RegionalChampion champion = ChampionSelectionScope.of(context).value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        ShowcaseSectionHeader(
          title: '${champion.title} Gallery',
          description: 'Visual matrix across available styles and shapes.',
        ),
        const SizedBox(height: 16),
        _buildChampionGallery(champion),
      ],
    );
  }

  Widget _buildChampionGallery(RegionalChampion champion) {
    switch (champion) {
      case RegionalChampion.wero:
        return Column(
          children: <Widget>[
            for (final WeroColor color in WeroColor.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ShowcaseTile(
                  background: color == WeroColor.black
                      ? const Color(0xFF1E293B)
                      : const Color(0xFFF8FAFC),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: <Widget>[
                      WeroButton(
                        color: color,
                        shape: WeroShape.rounded,
                        text: 'Pay with',
                        onPressed: () {},
                      ),
                      WeroButton(
                        color: color,
                        shape: WeroShape.pill,
                        text: 'Pay with',
                        onPressed: () {},
                      ),
                      WeroButton(color: color, onPressed: () {}),
                    ],
                  ),
                ),
              ),
          ],
        );

      case RegionalChampion.twint:
        return Column(
          children: <Widget>[
            for (final TwintColor color in TwintColor.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ShowcaseTile(
                  background: color == TwintColor.white
                      ? const Color(0xFF1E293B)
                      : const Color(0xFFF8FAFC),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: <Widget>[
                      TwintButton(
                        color: color,
                        shape: TwintShape.rounded,
                        text: 'Bezahlen mit',
                        onPressed: () {},
                      ),
                      TwintButton(
                        color: color,
                        shape: TwintShape.pill,
                        text: 'Bezahlen mit',
                        onPressed: () {},
                      ),
                      TwintButton(color: color, onPressed: () {}),
                    ],
                  ),
                ),
              ),
          ],
        );

      case RegionalChampion.ideal:
        return Column(
          children: <Widget>[
            for (final IdealColor color in IdealColor.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ShowcaseTile(
                  background: const Color(0xFFF8FAFC),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: <Widget>[
                      IdealButton(
                        color: color,
                        shape: IdealShape.rounded,
                        text: 'Betaal met',
                        onPressed: () {},
                      ),
                      IdealButton(
                        color: color,
                        shape: IdealShape.pill,
                        text: 'Betaal met',
                        onPressed: () {},
                      ),
                      IdealButton(color: color, onPressed: () {}),
                    ],
                  ),
                ),
              ),
          ],
        );

      case RegionalChampion.blik:
        return Column(
          children: <Widget>[
            for (final BlikColor color in BlikColor.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ShowcaseTile(
                  background: color == BlikColor.white
                      ? const Color(0xFF1E293B)
                      : const Color(0xFFF8FAFC),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: <Widget>[
                      BlikButton(
                        color: color,
                        shape: BlikShape.rounded,
                        text: 'Zapłać z',
                        onPressed: () {},
                      ),
                      BlikButton(
                        color: color,
                        shape: BlikShape.pill,
                        text: 'Zapłać z',
                        onPressed: () {},
                      ),
                      BlikButton(color: color, onPressed: () {}),
                    ],
                  ),
                ),
              ),
          ],
        );

      case RegionalChampion.bancontact:
        return Column(
          children: <Widget>[
            for (final BancontactColor color in BancontactColor.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ShowcaseTile(
                  background: color == BancontactColor.white
                      ? const Color(0xFFF8FAFC)
                      : const Color(0xFF1E293B),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: <Widget>[
                      BancontactButton(
                        color: color,
                        shape: BancontactShape.rounded,
                        text: 'Betaal met',
                        onPressed: () {},
                      ),
                      BancontactButton(
                        color: color,
                        shape: BancontactShape.pill,
                        text: 'Betaal met',
                        onPressed: () {},
                      ),
                      BancontactButton(color: color, onPressed: () {}),
                    ],
                  ),
                ),
              ),
          ],
        );

      case RegionalChampion.bizum:
        return Column(
          children: <Widget>[
            for (final BizumColor color in BizumColor.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ShowcaseTile(
                  background: const Color(0xFFF8FAFC),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: <Widget>[
                      BizumButton(
                        color: color,
                        shape: BizumShape.rounded,
                        text: 'Pagar con',
                        onPressed: () {},
                      ),
                      BizumButton(
                        color: color,
                        shape: BizumShape.pill,
                        text: 'Pagar con',
                        onPressed: () {},
                      ),
                      BizumButton(color: color, onPressed: () {}),
                    ],
                  ),
                ),
              ),
          ],
        );

      case RegionalChampion.vipps:
        return Column(
          children: <Widget>[
            for (final VippsColor color in VippsColor.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ShowcaseTile(
                  background: color == VippsColor.white
                      ? const Color(0xFF1E293B)
                      : const Color(0xFFF8FAFC),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: <Widget>[
                      VippsButton(
                        color: color,
                        shape: VippsShape.rounded,
                        text: 'Betal med',
                        onPressed: () {},
                      ),
                      VippsButton(
                        color: color,
                        shape: VippsShape.pill,
                        text: 'Betal med',
                        onPressed: () {},
                      ),
                      VippsButton(color: color, onPressed: () {}),
                    ],
                  ),
                ),
              ),
          ],
        );
    }
  }
}

/// Small and medium size variants for every regional champion.
class EuropeanSizeGallerySection extends StatelessWidget {
  /// Creates the size gallery section.
  const EuropeanSizeGallerySection({super.key});

  @override
  Widget build(BuildContext context) {
    final RegionalChampion champion = ChampionSelectionScope.of(context).value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        ShowcaseSectionHeader(
          title: 'Small & Medium Size Variants',
          description:
              'Compact icon and medium size variations for '
              '${champion.title}.',
        ),
        const SizedBox(height: 16),
        _buildSizeTile(context, champion),
      ],
    );
  }

  Widget _buildSizeTile(BuildContext context, RegionalChampion champion) {
    void handlePress(String name) => ShowcaseFeedback.show(
      context,
      '$name payment action triggered!',
      background: const Color(0xFF1E293B),
    );

    Widget mediumBtn;
    Widget compactBtn;
    switch (champion) {
      case RegionalChampion.wero:
        mediumBtn = WeroButton(
          onPressed: () => handlePress('Wero Medium'),
          variant: PayButtonVariant.medium,
          width: 140,
        );
        compactBtn = WeroButton(
          onPressed: () => handlePress('Wero Compact'),
          variant: PayButtonVariant.compact,
          width: 52,
        );
        break;
      case RegionalChampion.twint:
        mediumBtn = TwintButton(
          onPressed: () => handlePress('TWINT Medium'),
          variant: PayButtonVariant.medium,
          width: 140,
        );
        compactBtn = TwintButton(
          onPressed: () => handlePress('TWINT Compact'),
          variant: PayButtonVariant.compact,
          width: 52,
        );
        break;
      case RegionalChampion.ideal:
        mediumBtn = IdealButton(
          onPressed: () => handlePress('iDEAL Medium'),
          variant: PayButtonVariant.medium,
          width: 140,
        );
        compactBtn = IdealButton(
          onPressed: () => handlePress('iDEAL Compact'),
          variant: PayButtonVariant.compact,
          width: 52,
        );
        break;
      case RegionalChampion.blik:
        mediumBtn = BlikButton(
          onPressed: () => handlePress('BLIK Medium'),
          variant: PayButtonVariant.medium,
          width: 140,
        );
        compactBtn = BlikButton(
          onPressed: () => handlePress('BLIK Compact'),
          variant: PayButtonVariant.compact,
          width: 52,
        );
        break;
      case RegionalChampion.bancontact:
        mediumBtn = BancontactButton(
          onPressed: () => handlePress('Bancontact Medium'),
          variant: PayButtonVariant.medium,
          width: 140,
        );
        compactBtn = BancontactButton(
          onPressed: () => handlePress('Bancontact Compact'),
          variant: PayButtonVariant.compact,
          width: 52,
        );
        break;
      case RegionalChampion.bizum:
        mediumBtn = BizumButton(
          onPressed: () => handlePress('Bizum Medium'),
          variant: PayButtonVariant.medium,
          width: 140,
        );
        compactBtn = BizumButton(
          onPressed: () => handlePress('Bizum Compact'),
          variant: PayButtonVariant.compact,
          width: 52,
        );
        break;
      case RegionalChampion.vipps:
        mediumBtn = VippsButton(
          onPressed: () => handlePress('Vipps Medium'),
          variant: PayButtonVariant.medium,
          width: 140,
        );
        compactBtn = VippsButton(
          onPressed: () => handlePress('Vipps Compact'),
          variant: PayButtonVariant.compact,
          width: 52,
        );
        break;
    }

    return ShowcaseTile(
      background: const Color(0xFFF8FAFC),
      label: '${champion.title.toUpperCase()} VARIANTS',
      child: Wrap(
        spacing: 24,
        runSpacing: 12,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                'Medium (Wordmark)',
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
              const SizedBox(height: 4),
              mediumBtn,
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                'Small / Compact (Icon)',
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
              const SizedBox(height: 4),
              compactBtn,
            ],
          ),
        ],
      ),
    );
  }
}
