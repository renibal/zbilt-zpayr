// Generates the 1024x1024 source app icon and its copies.
// Run with: dart run tool/generate_icon.dart
// Then regenerate all platform sizes with: dart run flutter_launcher_icons
//
// Build-time tool, not part of the shipped app, hence `image` living in
// dev_dependencies.
import 'dart:io';
import 'dart:math';
import 'package:image/image.dart' as img;

const int size = 1024;

/// Share of the icon the mark fills. Leaves room for round launcher masks.
const double markScale = 0.76;

// AppColors.primary, AppColors.secondary and white.
const _navy = [0x10, 0x23, 0x3F];
const _teal = [0x13, 0x9A, 0x8C];
const _white = [0xFF, 0xFF, 0xFF];

/// Signed distance to a rounded rectangle; negative inside.
double _roundRect(double x, double y, double l, double t, double r, double b, double radius) {
  final qx = (x - (l + r) / 2).abs() - (r - l) / 2 + radius;
  final qy = (y - (t + b) / 2).abs() - (b - t) / 2 + radius;
  return sqrt(pow(max(qx, 0), 2) + pow(max(qy, 0), 2)) + min(max(qx, qy), 0) - radius;
}

/// Signed distance to a line with round caps.
double _line(double x, double y, double ax, double ay, double bx, double by, double width) {
  final dx = bx - ax, dy = by - ay;
  final h = (((x - ax) * dx + (y - ay) * dy) / (dx * dx + dy * dy)).clamp(0.0, 1.0);
  return sqrt(pow(x - ax - dx * h, 2) + pow(y - ay - dy * h, 2)) - width / 2;
}

/// Signed distance to the four rounded scan-frame corners.
double _scanFrame(double x, double y) {
  // Mirror everything into the top-left corner.
  final u = 50 - (x - 50).abs(), v = 50 - (y - 50).abs();
  if (u < 20 && v < 20) return (sqrt(pow(u - 20, 2) + pow(v - 20, 2)) - 15).abs() - 3.5;
  return min(_line(u, v, 5, 20, 5, 30, 7), _line(u, v, 20, 5, 30, 5, 7));
}

void main() {
  final image = img.Image(width: size, height: size, numChannels: 4);
  const unit = 100 / (size * markScale); // grid units per pixel

  // Full-bleed white background: launcher tooling applies its own masking.
  // Geometry is on the same 100x100 grid as lib/widgets/zpayr_logo.dart.
  for (final p in image) {
    final x = 50 + (p.x + 0.5 - size / 2) * unit;
    final y = 50 + (p.y + 0.5 - size / 2) * unit;
    var c = _white.map((v) => v.toDouble()).toList();
    void paint(List<int> color, double distance) {
      final a = (0.5 - distance / unit).clamp(0.0, 1.0);
      c = [for (var i = 0; i < 3; i++) c[i] + (color[i] - c[i]) * a];
    }

    paint(_teal, _scanFrame(x, y));
    paint(_navy, _roundRect(x, y, 15, 27, 85, 73, 8)); // card
    paint(_teal, _roundRect(x, y, 24, 36, 40, 48, 3)); // chip
    paint(_white, _line(x, y, 26, 62, 42, 62, 5)); // number line
    paint(
      _white,
      [
        _line(x, y, 54, 39, 74, 39, 7),
        _line(x, y, 74, 39, 54, 61, 7),
        _line(x, y, 54, 61, 74, 61, 7),
      ].reduce(min),
    ); // "Z"
    p.setRgba(c[0].round(), c[1].round(), c[2].round(), 255);
  }

  void write(String path, img.Image picture) {
    File(path)
      ..parent.createSync(recursive: true)
      ..writeAsBytesSync(img.encodePng(picture));
    stdout.writeln('Wrote $path');
  }

  write('assets/icon/icon.png', image);
  write('store-assets/icons/icon-1024.png', image);
  write(
    'website/img/favicon.png',
    img.copyResize(image, width: 192, height: 192, interpolation: img.Interpolation.average),
  );
}
