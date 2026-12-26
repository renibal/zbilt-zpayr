import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';

/// The zpayr brand mark: a debit card (chip, "Z", number line) inside a
/// rounded teal scan frame. Transparent background, so it can be used inline.
///
/// The geometry is on a 100x100 grid and must match `tool/generate_icon.dart`
/// (launcher icons) and the inline SVG in `website/*.html`.
class ZpayrMark extends StatelessWidget {
  const ZpayrMark({super.key, this.size = 40});

  final double size;

  @override
  Widget build(BuildContext context) {
    // Navy card on light surfaces, near-white card on dark ones: a fixed navy
    // would disappear against the dark theme's background.
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return CustomPaint(
      painter: _MarkPainter(
        cardColor: AppColors.textPrimaryFor(context),
        detailColor: isDark ? AppColors.primary : Colors.white,
      ),
      size: Size.square(size),
    );
  }
}

/// Strokes four rounded scan-frame corners along the edges of [rect]. Shared
/// by the brand mark and the frame around payment codes.
void paintScanFrame(
  Canvas canvas,
  Rect rect, {
  required double radius,
  required double length,
  required double strokeWidth,
}) {
  final paint = Paint()
    ..color = AppColors.secondary
    ..style = PaintingStyle.stroke
    ..strokeWidth = strokeWidth
    ..strokeCap = StrokeCap.round;

  void corner(Offset at, double dx, double dy) {
    canvas.drawPath(
      Path()
        ..moveTo(at.dx, at.dy + dy * length)
        ..lineTo(at.dx, at.dy + dy * radius)
        ..arcToPoint(
          Offset(at.dx + dx * radius, at.dy),
          radius: Radius.circular(radius),
          clockwise: dx * dy > 0,
        )
        ..lineTo(at.dx + dx * length, at.dy),
      paint,
    );
  }

  corner(rect.topLeft, 1, 1);
  corner(rect.topRight, -1, 1);
  corner(rect.bottomLeft, 1, -1);
  corner(rect.bottomRight, -1, -1);
}

class _MarkPainter extends CustomPainter {
  _MarkPainter({required this.cardColor, required this.detailColor});

  final Color cardColor;
  final Color detailColor;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 100);

    paintScanFrame(
      canvas,
      const Rect.fromLTRB(5, 5, 95, 95),
      radius: 15,
      length: 25,
      strokeWidth: 7,
    );

    canvas.drawRRect(
      RRect.fromLTRBR(15, 27, 85, 73, const Radius.circular(8)),
      Paint()..color = cardColor,
    );
    // Chip.
    canvas.drawRRect(
      RRect.fromLTRBR(24, 36, 40, 48, const Radius.circular(3)),
      Paint()..color = AppColors.secondary,
    );

    final detail = Paint()
      ..color = detailColor
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    // Number line.
    canvas.drawLine(
      const Offset(26, 62),
      const Offset(42, 62),
      detail..strokeWidth = 5,
    );
    // "Z".
    canvas.drawPath(
      Path()
        ..moveTo(54, 39)
        ..lineTo(74, 39)
        ..lineTo(54, 61)
        ..lineTo(74, 61),
      detail..strokeWidth = 7,
    );
  }

  @override
  bool shouldRepaint(covariant _MarkPainter oldDelegate) =>
      oldDelegate.cardColor != cardColor ||
      oldDelegate.detailColor != detailColor;
}
