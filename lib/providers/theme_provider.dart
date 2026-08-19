import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// یہ کلاس تھیم (Dark/Light) کو ہینڈل کرے گی
class ThemeNotifier extends StateNotifier<ThemeMode> {
  ThemeNotifier() : super(ThemeMode.system);

  void toggleTheme(bool isDark) {
    state = isDark ? ThemeMode.dark : ThemeMode.light;
  }
}

// اس پرووائیڈر کے ذریعے پوری ایپ میں تھیم ایکسیس کیا جائے گا
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  return ThemeNotifier();
});