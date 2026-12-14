import 'package:material_ui/material_ui.dart';

/// A padded card that hosts one interactive or static showcase section.
class ShowcaseSectionCard extends StatelessWidget {
  /// Creates a section card. [child] is the section body.
  const ShowcaseSectionCard({
    required this.child,
    this.padding = const EdgeInsets.all(20),
    super.key,
  });

  /// Section body.
  final Widget child;

  /// Inner padding of the card.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(padding: padding, child: child),
    );
  }
}

/// Section heading with an optional leading icon and trailing description.
class ShowcaseSectionHeader extends StatelessWidget {
  /// Creates a section heading.
  const ShowcaseSectionHeader({
    required this.title,
    this.icon,
    this.iconColor,
    this.description,
    super.key,
  });

  /// Heading text.
  final String title;

  /// Optional leading icon.
  final IconData? icon;

  /// Optional icon tint.
  final Color? iconColor;

  /// Optional description rendered under the heading.
  final String? description;

  @override
  Widget build(BuildContext context) {
    final TextStyle? titleStyle = Theme.of(context).textTheme.titleLarge
        ?.copyWith(fontWeight: FontWeight.bold);
    final Widget heading = icon == null
        ? Text(title, style: titleStyle)
        : Row(
            children: <Widget>[
              Icon(icon, color: iconColor),
              const SizedBox(width: 8),
              Flexible(child: Text(title, style: titleStyle)),
            ],
          );

    if (description == null) {
      return heading;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        heading,
        const SizedBox(height: 8),
        Text(description!, style: TextStyle(color: Colors.grey.shade600)),
      ],
    );
  }
}

/// A framed tile used by every gallery grid.
class ShowcaseTile extends StatelessWidget {
  /// Creates a gallery tile.
  const ShowcaseTile({
    required this.child,
    this.label,
    this.background = Colors.white,
    this.labelColor,
    this.padding = const EdgeInsets.all(16),
    this.constraints,
    super.key,
  });

  /// Tile content.
  final Widget child;

  /// Optional small label rendered above [child].
  final String? label;

  /// Tile background color.
  final Color background;

  /// Label color, defaults to [Colors.black87].
  final Color? labelColor;

  /// Inner padding of the tile.
  final EdgeInsetsGeometry padding;

  /// Optional size constraints for grid alignment.
  final BoxConstraints? constraints;

  @override
  Widget build(BuildContext context) {
    final Widget content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (label != null) ...<Widget>[
          Text(
            label!,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: labelColor ?? Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
        ],
        child,
      ],
    );

    return Container(
      padding: padding,
      constraints: constraints,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: content,
    );
  }
}

/// The live-preview canvas shared by all playgrounds.
class ShowcasePreview extends StatelessWidget {
  /// Creates a preview canvas around [child].
  const ShowcasePreview({
    required this.child,
    this.background = const Color(0xFFF7F9FA),
    super.key,
  });

  /// Widget shown inside the canvas.
  final Widget child;

  /// Canvas background color.
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 16),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Center(child: child),
    );
  }
}

/// Multi-column gallery wrapper with the shared spacing rules.
class ShowcaseWrap extends StatelessWidget {
  /// Creates a wrapping grid.
  const ShowcaseWrap({
    required this.children,
    this.spacing = 16,
    this.runSpacing = 16,
    this.alignment = WrapAlignment.start,
    super.key,
  });

  /// Grid children.
  final List<Widget> children;

  /// Horizontal gap between children.
  final double spacing;

  /// Vertical gap between rows.
  final double runSpacing;

  /// Wrapping cross-axis alignment.
  final WrapAlignment alignment;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: spacing,
      runSpacing: runSpacing,
      alignment: alignment,
      children: children,
    );
  }
}

/// Gallery heading block: title, description and the tile grid.
class ShowcaseGallerySection extends StatelessWidget {
  /// Creates a gallery section.
  const ShowcaseGallerySection({
    required this.title,
    required this.description,
    required this.children,
    super.key,
  });

  /// Section title.
  final String title;

  /// Section description.
  final String description;

  /// Tiles of the gallery.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(description, style: TextStyle(color: Colors.grey.shade600)),
        const SizedBox(height: 16),
        ShowcaseWrap(children: children),
      ],
    );
  }
}
