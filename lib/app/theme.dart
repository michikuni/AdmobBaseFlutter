import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

const primaryColor = Color(0xFF4F46E5);

ThemeData buildTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(seedColor: primaryColor, brightness: brightness).copyWith(
    primary: brightness == Brightness.light ? primaryColor : const Color(0xFFA5B4FC),
    primaryContainer: brightness == Brightness.light ? const Color(0xFFE0E7FF) : null,
  );
  return ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    // Màn trong luồng mở app chuyển tức thì; các màn còn lại theo chuẩn từng nền tảng
    pageTransitionsTheme: const PageTransitionsTheme(builders: {
      TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
    }),
  );
}
