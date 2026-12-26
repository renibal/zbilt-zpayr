import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../theme/app_colors.dart';
import 'zpayr_logo.dart';

/// Corner radius of the white card and of the scan frame on its edge.
const double _frameRadius = 14;

/// The scan-to-pay QR code: a generous white quiet zone on an elevated card
/// framed by the brand's teal scan-viewfinder corners (echoing `ZpayrMark`),
/// with an optional caption underneath ("Scan with a banking app"). Wrapped
/// in a [RepaintBoundary] via [boundaryKey] so the caller can screenshot just
/// the code for sharing, without the caption or surrounding chrome.
class PaymentQrCard extends StatelessWidget {
  const PaymentQrCard({
    super.key,
    required this.boundaryKey,
    required this.payload,
    this.size = 220,
    this.caption,
  });

  final GlobalKey boundaryKey;
  final String payload;
  final double size;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        RepaintBoundary(
          key: boundaryKey,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: Colors.white,
                  // Same radius as the scan frame drawn on this edge below.
                  borderRadius: BorderRadius.circular(_frameRadius),
                  border: Border.all(color: AppColors.borderLight),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: QrImageView(
                  data: payload,
                  version: QrVersions.auto,
                  // The EPC069-12 / GiroCode implementation guidelines call
                  // for error-correction level M (~15% recovery) — qr_flutter
                  // defaults to L (~7%), which is more fragile against the
                  // print/screen/glare degradation a scan-to-pay code
                  // typically has to survive. Matches the same level the
                  // website's JS QR generator already uses (see
                  // website/js/qr-generator.js, website/js/donation-qr.js).
                  errorCorrectionLevel: QrErrorCorrectLevel.M,
                  size: size,
                  backgroundColor: Colors.white,
                  eyeStyle: const QrEyeStyle(
                    eyeShape: QrEyeShape.square,
                    color: Colors.black,
                  ),
                  dataModuleStyle: const QrDataModuleStyle(
                    dataModuleShape: QrDataModuleShape.square,
                    color: Colors.black,
                  ),
                ),
              ),
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(painter: _CornerBracketsPainter()),
                ),
              ),
            ],
          ),
        ),
        if (caption != null) ...[
          const SizedBox(height: AppSpacing.sm2),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.smartphone_rounded,
                size: 16,
                color: AppColors.textMutedFor(context),
              ),
              const SizedBox(width: 6),
              Text(
                caption!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondaryFor(context),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// The brand's rounded scan frame, drawn flush with the card's bounds.
class _CornerBracketsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) => paintScanFrame(
    canvas,
    Offset.zero & size,
    radius: _frameRadius,
    length: 26,
    strokeWidth: 4,
  );

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
