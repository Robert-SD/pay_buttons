import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// A lightweight, Material-independent circular loading indicator used by
/// [PayButton] when `isLoading` is `true`.
class PayButtonLoadingIndicator extends StatefulWidget {
  /// Creates a circular loading indicator rendered in [color].
  const PayButtonLoadingIndicator({
    super.key,
    required this.color,
    this.size = 22.0,
    this.strokeWidth = 2.5,
  });

  /// The stroke color of the spinning arc.
  final Color color;

  /// The width and height of the indicator in logical pixels. Defaults to `22.0`.
  final double size;

  /// The thickness of the indicator arc in logical pixels. Defaults to `2.5`.
  final double strokeWidth;

  @override
  State<PayButtonLoadingIndicator> createState() =>
      _PayButtonLoadingIndicatorState();
}

class _PayButtonLoadingIndicatorState extends State<PayButtonLoadingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: RotationTransition(
        turns: _controller,
        child: CustomPaint(
          painter: _ArcSpinnerPainter(
            color: widget.color,
            strokeWidth: widget.strokeWidth,
          ),
        ),
      ),
    );
  }
}

class _ArcSpinnerPainter extends CustomPainter {
  const _ArcSpinnerPainter({
    required this.color,
    required this.strokeWidth,
  });

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final inset = strokeWidth / 2;
    final rect = Rect.fromLTWH(
      inset,
      inset,
      size.width - strokeWidth,
      size.height - strokeWidth,
    );

    canvas.drawArc(rect, 0, math.pi * 1.5, false, paint);
  }

  @override
  bool shouldRepaint(_ArcSpinnerPainter oldDelegate) =>
      color != oldDelegate.color || strokeWidth != oldDelegate.strokeWidth;
}
