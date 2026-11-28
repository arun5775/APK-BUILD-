import 'package:flutter/material.dart';

class CheckboxPainter extends CustomPainter {
  final double progress;
  final double boxProgress;
  final double checkProgress;
  final Color activeColor;
  final Color checkColor;
  final bool isHovered;

  CheckboxPainter({
    required this.progress,
    required this.boxProgress,
    required this.checkProgress,
    required this.activeColor,
    required this.checkColor,
    this.isHovered = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double scale = size.width / 24.0;
    final center = Offset(size.width / 2, size.height / 2);

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.scale(scale, scale);

    // Draw outer box (14x14 centered at 0,0)
    final boxRect = Rect.fromCenter(
      center: Offset.zero,
      width: 14,
      height: 14,
    );

    final cornerRadius = 2.0;

    if (progress < 1.0) {
      // Draw unchecked state - box with border
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..color = isHovered ? activeColor : activeColor.withOpacity(0.54);

      // Animate box corners
      final animatedRadius = cornerRadius * boxProgress;
      final rrect = RRect.fromRectAndRadius(boxRect, Radius.circular(animatedRadius));
      canvas.drawRRect(rrect, paint);
    }

    if (progress > 0) {
      // Draw filled background
      final fillPaint = Paint()
        ..style = PaintingStyle.fill
        ..color = activeColor;

      final animatedRadius = cornerRadius * boxProgress;
      final rrect = RRect.fromRectAndRadius(boxRect, Radius.circular(animatedRadius));
      canvas.drawRRect(rrect, fillPaint);

      // Draw checkmark
      _drawCheckmark(canvas, checkProgress, checkColor);
    }

    canvas.restore();
  }

  void _drawCheckmark(Canvas canvas, double progress, Color color) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = color;

    // Checkmark path from 80.xml (check_path_merged)
    // M 7.0,-9.0 c 0.0,0.0 -14.0,0.0 -14.0,0.0 c -1.1044921875,0.0 -2.0,0.8955078125 -2.0,2.0 c 0.0,0.0 0.0,14.0 0.0,14.0 c 0.0,1.1044921875 0.8955078125,2.0 2.0,2.0 c 0.0,0.0 14.0,0.0 14.0,0.0 c 1.1044921875,0.0 2.0,-0.8955078125 2.0,-2.0 c 0.0,0.0 0.0,-14.0 0.0,-14.0 c 0.0,-1.1044921875 -0.8955078125,-2.0 -2.0,-2.0 c 0.0,0.0 0.0,0.0 0.0,0.0 Z M -2.0,5.00001525879 c 0.0,0.0 -5.0,-5.00001525879 -5.0,-5.00001525879 c 0.0,0.0 1.41409301758,-1.41409301758 1.41409301758,-1.41409301758 c 0.0,0.0 3.58590698242,3.58601379395 3.58590698242,3.58601379395 c 0.0,0.0 7.58590698242,-7.58601379395 7.58590698242,-7.58601379395 c 0.0,0.0 1.41409301758,1.41409301758 1.41409301758,1.41409301758 c 0.0,0.0 -9.0,9.00001525879 -9.0,9.00001525879 Z

    // Simplified checkmark path: starts at (-5, 0), goes to (-1, 4), then to (6, -5)
    final path = Path();

    if (progress > 0) {
      // First segment: (-5, 0) to (-1, 4)
      final segment1Progress = (progress * 3).clamp(0.0, 1.0);
      if (segment1Progress > 0) {
        path.moveTo(-5, 0);
        path.lineTo(
          -5 + 4 * segment1Progress,
          0 + 4 * segment1Progress,
        );
      }

      // Second segment: (-1, 4) to (6, -5)
      final segment2Progress = ((progress - 0.33) * 3).clamp(0.0, 1.0);
      if (segment2Progress > 0) {
        path.moveTo(-1, 4);
        path.lineTo(
          -1 + 7 * segment2Progress,
          4 - 9 * segment2Progress,
        );
      }
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CheckboxPainter oldDelegate) {
    return progress != oldDelegate.progress ||
        boxProgress != oldDelegate.boxProgress ||
        checkProgress != oldDelegate.checkProgress ||
        activeColor != oldDelegate.activeColor ||
        checkColor != oldDelegate.checkColor ||
        isHovered != oldDelegate.isHovered;
  }
}

class RadioPainter extends CustomPainter {
  final double progress;
  final Color activeColor;
  final Color inactiveColor;

  RadioPainter({
    required this.progress,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double scale = size.width / 24.0;
    final center = Offset(size.width / 2, size.height / 2);

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.scale(scale, scale);

    // Outer ring (radius 9)
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // Inner dot (radius 5)
    final dotPaint = Paint()
      ..style = PaintingStyle.fill;

    if (progress < 1.0) {
      // Inactive state - just ring
      ringPaint.color = inactiveColor;
      canvas.drawCircle(Offset.zero, 9, ringPaint);
    }

    if (progress > 0) {
      // Active state - ring with active color
      ringPaint.color = activeColor;
      canvas.drawCircle(Offset.zero, 9, ringPaint);

      // Animated dot
      final dotRadius = 5.0 * progress;
      dotPaint.color = activeColor;
      canvas.drawCircle(Offset.zero, dotRadius, dotPaint);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(RadioPainter oldDelegate) {
    return progress != oldDelegate.progress ||
        activeColor != oldDelegate.activeColor ||
        inactiveColor != oldDelegate.inactiveColor;
  }
}

class SwitchPainter extends CustomPainter {
  final double progress;
  final Color activeTrackColor;
  final Color inactiveTrackColor;
  final Color thumbColor;

  SwitchPainter({
    required this.progress,
    required this.activeTrackColor,
    required this.inactiveTrackColor,
    required this.thumbColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final trackHeight = size.height * 0.5;
    final trackWidth = size.width;
    final thumbRadius = size.height * 0.5;
    final trackY = (size.height - trackHeight) / 2;

    // Track
    final trackPaint = Paint()
      ..style = PaintingStyle.fill;

    // Interpolate track color
    final trackColor = Color.lerp(inactiveTrackColor, activeTrackColor, progress)!;
    trackPaint.color = trackColor;

    final trackRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, trackY, trackWidth, trackHeight),
      Radius.circular(trackHeight / 2),
    );
    canvas.drawRRect(trackRect, trackPaint);

    // Thumb
    final thumbPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = thumbColor;

    final thumbX = thumbRadius + (trackWidth - 2 * thumbRadius) * progress;
    final thumbCenter = Offset(thumbX, size.height / 2);
    canvas.drawCircle(thumbCenter, thumbRadius, thumbPaint);
  }

  @override
  bool shouldRepaint(SwitchPainter oldDelegate) {
    return progress != oldDelegate.progress ||
        activeTrackColor != oldDelegate.activeTrackColor ||
        inactiveTrackColor != oldDelegate.inactiveTrackColor ||
        thumbColor != oldDelegate.thumbColor;
  }
}