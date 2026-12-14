import 'package:material_ui/material_ui.dart';

/// Vertical rhythm tokens shared by every showcase page.
abstract final class ShowcaseSpacing {
  /// Default page padding applied around the sliver list.
  static const EdgeInsets pagePadding = EdgeInsets.all(20);

  /// Gap between two unrelated sections, before the divider.
  static const double sectionGap = 32;

  /// Gap after a section divider.
  static const double sectionGapTight = 24;

  /// Gap between tiles inside a gallery grid.
  static const double tileGap = 12;
}

/// A padded, lazily built scroll body shared by every showcase route.
///
/// [sections] are mounted on demand by [SliverList.list], so a route only pays
/// for the widgets that are actually visible. Pass `const` section widgets so
/// rebuilds triggered deeper in the tree can short-circuit on identity.
class ShowcaseSliverScroll extends StatelessWidget {
  /// Creates a lazy scroll body.
  const ShowcaseSliverScroll({
    required this.sections,
    this.padding = ShowcaseSpacing.pagePadding,
    this.controller,
    super.key,
  });

  /// Sections rendered top to bottom, including their own spacing widgets.
  final List<Widget> sections;

  /// Padding around the sliver list.
  final EdgeInsetsGeometry padding;

  /// Optional scroll controller, mostly for tests and deep links.
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      controller: controller,
      slivers: <Widget>[
        SliverPadding(
          padding: padding,
          sliver: SliverList.list(children: sections),
        ),
      ],
    );
  }
}

/// A lazily built, padded scroll page used by every showcase route.
class ShowcasePage extends StatelessWidget {
  /// Creates a showcase route.
  const ShowcasePage({
    required this.title,
    required this.sections,
    this.padding = ShowcaseSpacing.pagePadding,
    this.appBarBackground,
    this.appBarForeground,
    this.appBarElevation = 0,
    this.actions,
    super.key,
  });

  /// Text shown in the app bar.
  final String title;

  /// Sections rendered top to bottom, including their own spacing widgets.
  final List<Widget> sections;

  /// Padding around the sliver list.
  final EdgeInsetsGeometry padding;

  /// Optional app bar background color.
  final Color? appBarBackground;

  /// Optional app bar foreground color.
  final Color? appBarForeground;

  /// App bar elevation, defaults to the framework default of `0`.
  final double appBarElevation;

  /// Optional app bar actions.
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        elevation: appBarElevation,
        backgroundColor: appBarBackground,
        foregroundColor: appBarForeground,
        actions: actions,
      ),
      body: ShowcaseSliverScroll(padding: padding, sections: sections),
    );
  }
}

/// Standard spacing + rule used between two showcase sections.
class ShowcaseDivider extends StatelessWidget {
  /// Creates the shared inter-section divider.
  const ShowcaseDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: <Widget>[
        SizedBox(height: ShowcaseSpacing.sectionGap),
        Divider(),
        SizedBox(height: ShowcaseSpacing.sectionGapTight),
      ],
    );
  }
}
