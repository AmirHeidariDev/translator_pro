import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  static const Color _primaryIndigo = Color(0xFF1A237E);

  static final ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: _primaryIndigo),
    useMaterial3: true,
    brightness: Brightness.light,
  );

  static final ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: _primaryIndigo),
    useMaterial3: true,
    brightness: Brightness.dark,
  );
}
