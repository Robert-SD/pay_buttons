import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Wraps [child] in a minimal Material-free [WidgetsApp] with configurable
/// platform [brightness].
Widget wrapTestApp(
  Widget child, {
  Brightness brightness = Brightness.light,
}) {
  return WidgetsApp(
    color: const Color(0xFFFFFFFF),
    builder: (context, _) => MediaQuery(
      data: MediaQuery.of(context).copyWith(platformBrightness: brightness),
      child: child,
    ),
  );
}

/// Finds the [PhysicalModel] rendering the surface of the given button [type].
PhysicalModel findButtonSurface(WidgetTester tester, Type type) {
  return tester.widget<PhysicalModel>(
    find.descendant(
      of: find.byType(type),
      matching: find.byType(PhysicalModel),
    ),
  );
}

/// Finds the [BoxDecoration] rendering the foreground border of the given button [type].
BoxDecoration findButtonDecoration(WidgetTester tester, Type type) {
  final decoratedBox = tester.widget<DecoratedBox>(
    find
        .descendant(
          of: find.byType(type),
          matching: find.byType(DecoratedBox),
        )
        .first,
  );
  return decoratedBox.decoration as BoxDecoration;
}
