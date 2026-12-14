import 'package:material_ui/material_ui.dart';

import 'catalog_entry.dart';

/// Catalog card that pushes [entry]'s route when tapped.
class CatalogCard extends StatelessWidget {
  /// Creates a catalog card.
  const CatalogCard({required this.entry, super.key});

  /// Route and styling of the card.
  final CatalogEntry entry;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: entry.badgeColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              entry.badgeText,
              style: TextStyle(
                color: entry.badgeTextColor,
                fontWeight: FontWeight.w900,
                fontSize: entry.badgeFontSize,
                fontStyle: entry.badgeFontStyle,
              ),
            ),
          ),
        ),
        title: Text(
          entry.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(entry.subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.of(context).push(entry.route),
      ),
    );
  }
}
