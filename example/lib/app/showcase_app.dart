import 'package:material_ui/material_ui.dart';

import '../catalog/catalog_home_page.dart';
import 'showcase_theme.dart';

/// Root widget of the pay_buttons web catalog.
class PayButtonsExampleApp extends StatelessWidget {
  /// Creates the catalog application.
  const PayButtonsExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pay Buttons Gallery',
      debugShowCheckedModeBanner: false,
      theme: ShowcaseTheme.light(),
      home: const CatalogHomePage(),
    );
  }
}
