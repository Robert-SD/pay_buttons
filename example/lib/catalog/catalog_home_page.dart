import 'package:material_ui/material_ui.dart';

import '../app/showcase_theme.dart';
import '../showcase/showcase_page.dart';
import 'catalog_card.dart';
import 'catalog_entry.dart';
import 'default_buttons_section.dart';

/// Home page of the catalog: zero-configuration buttons plus the showcase cards.
class CatalogHomePage extends StatelessWidget {
  /// Creates the catalog home page.
  const CatalogHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pay Buttons Component Catalog'),
        elevation: 1,
      ),
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double horizontalPadding = ((constraints.maxWidth - 720) / 2)
              .clamp(16.0, double.infinity);

          return ShowcaseSliverScroll(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 16.0,
            ),
            sections: <Widget>[
              const DefaultButtonsSection(),
              const SizedBox(height: 28),
              const _CustomizeHeader(),
              const SizedBox(height: 12),
              // Cards mount on demand, so a route only pays for what is visible.
              for (final CatalogEntry entry in catalogEntries)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: CatalogCard(entry: entry),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _CustomizeHeader extends StatelessWidget {
  const _CustomizeHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text(
          'Customize Payment Buttons',
          style: ShowcaseTheme.sectionTitle,
        ),
        const SizedBox(height: 6),
        Text(
          'Interactive playgrounds to customize colors, shapes, typography, '
          'and states.',
          style: ShowcaseTheme.sectionDescription,
        ),
      ],
    );
  }
}
