import 'package:material_ui/material_ui.dart';

/// Labelled dropdown used by the playgrounds.
class ShowcaseDropdown<T> extends StatelessWidget {
  /// Creates a labelled dropdown.
  const ShowcaseDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    this.itemLabel,
    super.key,
  });

  /// Prefix shown before the current value, e.g. `Color`.
  final String label;

  /// Currently selected value.
  final T value;

  /// Selectable values.
  final Iterable<T> items;

  /// Selection callback.
  final ValueChanged<T> onChanged;

  /// Optional label builder, defaults to the enum/`toString` name.
  final String Function(T item)? itemLabel;

  String _label(T item) => itemLabel?.call(item) ?? '$item'.split('.').last;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        // A dropdown sizes to its widest item, so on narrow viewports it has to
        // expand and ellipsize instead of overflowing the row it sits in.
        final bool isTight = constraints.maxWidth < 420;
        return DropdownButton<T>(
          value: value,
          isExpanded: isTight,
          items: items
              .map(
                (T item) => DropdownMenuItem<T>(
                  value: item,
                  child: Text(
                    '$label: ${_label(item)}',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              )
              .toList(growable: false),
          onChanged: (T? selected) {
            if (selected != null) onChanged(selected);
          },
        );
      },
    );
  }
}

/// Labelled slider row used by the playgrounds.
class ShowcaseSlider extends StatelessWidget {
  /// Creates a slider row.
  const ShowcaseSlider({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.divisions,
    this.unit = 'dp',
    super.key,
  });

  /// Row label.
  final String label;

  /// Current value.
  final double value;

  /// Minimum value.
  final double min;

  /// Maximum value.
  final double max;

  /// Value callback.
  final ValueChanged<double> onChanged;

  /// Optional number of discrete steps.
  final int? divisions;

  /// Unit suffix rendered after the numeric value.
  final String unit;

  @override
  Widget build(BuildContext context) {
    final String rendered = '${value.round()} $unit';
    return Row(
      children: <Widget>[
        SizedBox(width: 80, child: Text(label)),
        Expanded(
          child: Slider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            label: rendered,
            onChanged: onChanged,
          ),
        ),
        Text(rendered),
      ],
    );
  }
}

/// Compact text input used by the playgrounds.
class ShowcaseTextInput extends StatelessWidget {
  /// Creates a labelled text field.
  const ShowcaseTextInput({
    required this.label,
    required this.controller,
    required this.onChanged,
    this.width = 200,
    super.key,
  });

  /// Field label.
  final String label;

  /// Text controller owned by the parent state.
  final TextEditingController controller;

  /// Change callback.
  final ValueChanged<String> onChanged;

  /// Fixed field width.
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: TextField(
        decoration: InputDecoration(labelText: label, isDense: true),
        controller: controller,
        onChanged: onChanged,
      ),
    );
  }
}

/// Toggle chip row used by the playgrounds.
class ShowcaseChipGroup extends StatelessWidget {
  /// Creates a wrapping row of chips.
  const ShowcaseChipGroup({
    required this.children,
    this.spacing = 24,
    super.key,
  });

  /// Chip widgets.
  final List<Widget> children;

  /// Horizontal gap between chips.
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Wrap(spacing: spacing, runSpacing: 8, children: children);
  }
}

/// Single toggle chip bound to a boolean.
class ShowcaseToggleChip extends StatelessWidget {
  /// Creates a boolean toggle chip.
  const ShowcaseToggleChip({
    required this.label,
    required this.selected,
    required this.onChanged,
    super.key,
  });

  /// Chip label.
  final String label;

  /// Whether the chip is active.
  final bool selected;

  /// Toggle callback.
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: onChanged,
    );
  }
}
