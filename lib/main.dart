import 'package:flutter/material.dart';
import 'package:ui_kit/foundations_theme/extensions.dart';
import 'package:ui_kit/foundations_theme/foundations_color_scheme.dart';
import 'package:ui_kit/foundations_theme/foundations_text_theme.dart';
import 'package:ui_kit/widgetbook/buttons/styled_elebated_button_wb.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'main.directories.g.dart';

void main() {
  runApp(const WidgetbookApp());
}

@widgetbook.App()
class WidgetbookApp extends StatelessWidget {
  const WidgetbookApp({super.key});

  @override
  Widget build(BuildContext context) {
    final light = uiKitTheme(isDark: false);
    final dark = uiKitTheme(isDark: true);

    return Widgetbook.material(
      directories: directories,
      appBuilder: (context, child) {
        final brightness = Theme.of(context).brightness;
        final theme = light;

        return MaterialApp(
          theme: light,
          darkTheme: dark,
          themeMode: ThemeMode.light,
          // themeMode: brightness == Brightness.dark
          //     ? ThemeMode.dark
          //     : ThemeMode.light,
          home: Theme(
            data: theme,
            child: Scaffold(body: child),
          ),
        );
      },
    );
  }
}

ThemeData uiKitTheme({required bool isDark}) {
  final colors = isDark
      ? FoundationsColorScheme.dark()
      : FoundationsColorScheme.light();

  final text = FoundationsTextTheme.fromColors(colors);

  return ThemeData(
    brightness: isDark ? Brightness.dark : Brightness.light,
    colorScheme: colors.toMaterialColorScheme(isDark: isDark),
    textTheme: text.toTextTheme(),
    extensions: <ThemeExtension<dynamic>>[colors, text],
  );
}
