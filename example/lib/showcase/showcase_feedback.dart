import 'package:material_ui/material_ui.dart';

/// Shared transient feedback used by every showcase action button.
abstract final class ShowcaseFeedback {
  /// Neutral dark surface used for generic actions.
  static const Color neutral = Color(0xFF1E293B);

  /// Replaces the current snack bar with [message].
  static void show(
    BuildContext context,
    String message, {
    Color background = neutral,
  }) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: background,
          duration: const Duration(seconds: 2),
        ),
      );
  }
}
