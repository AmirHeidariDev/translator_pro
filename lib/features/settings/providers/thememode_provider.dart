import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:translator_pro/core/constants/storage_keys.dart';

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    print(ThemeMode.values);
    _loadSavedTheme();
    return ThemeMode.system;
  }

  Future<void> _loadSavedTheme() async {
    final prfrs = await SharedPreferences.getInstance();
    final savedName = prfrs.getString(StorageKeys.themeMode);
    if (savedName == null) return;

    final ThemeMode? matchedMode = switch (savedName) {
      "light" => ThemeMode.light,
      "dark" => ThemeMode.dark,
      "system" => ThemeMode.system,
      _ => null,
    };

    if (matchedMode != null) {
      state = matchedMode;
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    final prfrs = await SharedPreferences.getInstance();
    await prfrs.setString(StorageKeys.themeMode, mode.name);
  }
}
