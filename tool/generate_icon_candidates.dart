// Generates three 1024px launcher-icon candidates for design selection.
// Run with: dart run tool/generate_icon_candidates.dart
// This does not replace assets/icon/icon.png. Promote the selected candidate
// deliberately, then run `dart run flutter_launcher_icons`.
import 'dart:io';

import 'package:image/image.dart' as img;

const _size = 1024;
const _indigo = (79, 70, 229);
const _cyan = (14, 165, 233);
const _navy = (11, 17, 32);

void main() {
  final output = Directory('store-assets/icons/candidates')
    ..createSync(recursive: true);
  _write(output, '01-scan-transfer.png', _scanTransfer());
  _write(output, '02-sepa-route.png', _sepaRoute());
  _write(output, '03-z-monogram.png', _zMonogram());
}

void _write(Directory output, String name, img.Image image) {
  final bytes = img.encodePng(image);
  File('${output.path}/$name').writeAsBytesSync(bytes);
  stdout.writeln('Wrote ${output.path}/$name (${bytes.length} bytes)');
}

img.Image _base({required bool dark}) {
  final image = img.Image(width: _size, height: _size, numChannels: 4);
  final from = dark ? _navy : _indigo;
  final to = dark ? _indigo : _cyan;
  for (var y = 0; y < _size; y++) {
    for (var x = 0; x < _size; x++) {
      final t = ((x * 0.55 + y) / (1.55 * _size)).clamp(0.0, 1.0);
      image.setPixelRgba(
        x,
        y,
        (from.$1 + (to.$1 - from.$1) * t).round(),
        (from.$2 + (to.$2 - from.$2) * t).round(),
        (from.$3 + (to.$3 - from.$3) * t).round(),
        255,
      );
    }
  }
  return image;
}

void _corner(
  img.Image image,
  double x,
  double y,
  double dx,
  double dy,
  img.Color color,
) {
  const length = _size * 0.17;
  const stroke = _size * 0.045;
  img.drawLine(
    image,
    x1: x.round(),
    y1: (y + dy * length).round(),
    x2: x.round(),
    y2: y.round(),
    color: color,
    thickness: stroke,
    antialias: true,
  );
  img.drawLine(
    image,
    x1: x.round(),
    y1: y.round(),
    x2: (x + dx * length).round(),
    y2: y.round(),
    color: color,
    thickness: stroke,
    antialias: true,
  );
}

img.Image _scanTransfer() {
  final image = _base(dark: false);
  final white = img.ColorRgba8(255, 255, 255, 255);
  final pale = img.ColorRgba8(224, 231, 255, 255);
  _corner(image, _size * 0.19, _size * 0.19, 1, 1, white);
  _corner(image, _size * 0.81, _size * 0.81, -1, -1, white);
  img.fillCircle(image, x: 512, y: 512, radius: 178, color: pale);
  img.fillPolygon(
    image,
    color: img.ColorRgba8(_indigo.$1, _indigo.$2, _indigo.$3, 255),
    vertices: [
      img.Point(552, 325),
      img.Point(382, 535),
      img.Point(486, 535),
      img.Point(448, 699),
      img.Point(652, 470),
      img.Point(546, 470),
    ],
  );
  return image;
}

img.Image _sepaRoute() {
  final image = _base(dark: true);
  final white = img.ColorRgba8(255, 255, 255, 255);
  final cyan = img.ColorRgba8(_cyan.$1, _cyan.$2, _cyan.$3, 255);
  img.fillCircle(image, x: 278, y: 512, radius: 110, color: white);
  img.fillCircle(image, x: 746, y: 512, radius: 110, color: white);
  img.drawLine(
    image,
    x1: 384,
    y1: 512,
    x2: 625,
    y2: 512,
    color: cyan,
    thickness: 44,
    antialias: true,
  );
  img.fillPolygon(
    image,
    color: cyan,
    vertices: [
      img.Point(708, 512),
      img.Point(598, 426),
      img.Point(598, 478),
      img.Point(430, 478),
      img.Point(430, 546),
      img.Point(598, 546),
      img.Point(598, 598),
    ],
  );
  // Two scan corners retain the recognisable zpayr mark language.
  _corner(image, _size * 0.19, _size * 0.19, 1, 1, white);
  _corner(image, _size * 0.81, _size * 0.81, -1, -1, white);
  return image;
}

img.Image _zMonogram() {
  final image = _base(dark: false);
  final white = img.ColorRgba8(255, 255, 255, 255);
  final navy = img.ColorRgba8(_navy.$1, _navy.$2, _navy.$3, 255);
  img.fillCircle(image, x: 512, y: 512, radius: 290, color: white);
  // A geometric z carries the product name while the small corner marks retain
  // the scan-code association at launcher size.
  img.fillPolygon(
    image,
    color: navy,
    vertices: [
      img.Point(340, 348),
      img.Point(704, 348),
      img.Point(704, 420),
      img.Point(499, 603),
      img.Point(704, 603),
      img.Point(704, 676),
      img.Point(320, 676),
      img.Point(320, 603),
      img.Point(526, 420),
      img.Point(340, 420),
    ],
  );
  _corner(
    image,
    _size * 0.25,
    _size * 0.25,
    1,
    1,
    img.ColorRgba8(_indigo.$1, _indigo.$2, _indigo.$3, 255),
  );
  _corner(
    image,
    _size * 0.75,
    _size * 0.75,
    -1,
    -1,
    img.ColorRgba8(_indigo.$1, _indigo.$2, _indigo.$3, 255),
  );
  return image;
}
