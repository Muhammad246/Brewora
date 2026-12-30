import 'dart:io';
import 'package:image/image.dart' as img;

void main() {
  const int size = 512;
  // Create solid image with Espresso background (#38251C -> R:56, G:37, B:28)
  final image = img.Image(width: size, height: size);
  final background = img.ColorRgb8(56, 37, 28);
  final creamColor = img.ColorRgb8(248, 242, 232);
  final caramelColor = img.ColorRgb8(201, 154, 107);

  // Fill background
  img.fill(image, color: background);

  // Draw rounded outer ring
  img.drawCircle(image, x: size ~/ 2, y: size ~/ 2, radius: 220, color: caramelColor);
  img.drawCircle(image, x: size ~/ 2, y: size ~/ 2, radius: 212, color: background);

  // Draw coffee cup body
  img.fillRect(image, x1: 170, y1: 220, x2: 340, y2: 370, color: creamColor);
  img.fillCircle(image, x: 255, y: 370, radius: 85, color: creamColor);

  // Draw cup handle
  img.drawCircle(image, x: 340, y: 280, radius: 40, color: creamColor);
  img.drawCircle(image, x: 340, y: 280, radius: 22, color: background);

  // Save image PNG
  final pngBytes = img.encodePng(image);
  File('assets/branding/app_icon.png').writeAsBytesSync(pngBytes);
  print('Brewora launcher icon generated successfully at assets/branding/app_icon.png');
}
