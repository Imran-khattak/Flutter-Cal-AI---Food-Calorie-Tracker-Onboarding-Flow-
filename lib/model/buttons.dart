import 'dart:ui';

/// Simple struct for button styles
class ButtonStyleData {
  final Color fillColor;
  final Color borderColor;
  final Color textColor;
  final double cornerRadius;
  const ButtonStyleData({
    required this.fillColor,
    required this.borderColor,
    required this.textColor,
    required this.cornerRadius,
  });
}
