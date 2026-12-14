import 'package:material_ui/material_ui.dart';

/// Design tokens for the web catalog.
abstract final class ShowcaseTheme {
  /// Brand seed color used to derive the Material 3 scheme.
  static const Color seed = Color(0xFF003087);

  /// Builds the light theme used by the catalog.
  static ThemeData light() {
    final ColorScheme scheme = ColorScheme.fromSeed(seedColor: seed);
    return ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      // Fade transitions avoid the full-page snapshot the default zoom
      // transition takes on web, which is the single most expensive part of a
      // route change.
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: <TargetPlatform, PageTransitionsBuilder>{
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.macOS: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.fuchsia: FadeForwardsPageTransitionsBuilder(),
        },
      ),
    );
  }

  /// Style for a section heading inside a route body.
  static const TextStyle sectionTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.2,
  );

  /// Style for a section description inside a route body.
  static TextStyle get sectionDescription =>
      TextStyle(color: Colors.grey.shade600, fontSize: 14);
}
