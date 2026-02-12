import 'package:flutter/material.dart';
import 'package:ui_kit/foundations_theme/foundations_color_scheme.dart';
import 'package:ui_kit/foundations_theme/foundations_text_theme.dart';

extension BuildContextExtensions on BuildContext {
  FoundationsColorScheme get foundationsColors =>
      Theme.of(this).extension<FoundationsColorScheme>()!;
  FoundationsTextTheme get foundationsText =>
      Theme.of(this).extension<FoundationsTextTheme>()!;
}
