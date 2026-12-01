import 'package:flutter/material.dart';

class AppTheme {
  ThemeData getTheme({Brightness brightness = Brightness.light}) => ThemeData(
    brightness: brightness,
    colorSchemeSeed: const Color(0xFF1B1B1B),
  );
}
