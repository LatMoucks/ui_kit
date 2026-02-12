import 'package:flutter/material.dart';
import 'package:ui_kit/foundations_theme/foundations_color_scheme.dart';

class FoundationsTextTheme extends ThemeExtension<FoundationsTextTheme> {
  //^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  // NOTE:
  // The associated color is just the default color for that
  // text. It's possible to use different colors given what the design
  // calls for. We should prefer using default colors where possible.
  //....................................................................

  // Title - Bold
  // Used for major title copy. Highest emphasis.
  // Associated color: text1
  // Default: 32px, Max: 48px
  final TextStyle title;

  // Header 1 - Bold
  // Highest level of header, typically for displayed data KPIs.
  // Associated color: text1
  // Default: 24px, Max: 36px
  final TextStyle header1;

  // Header 2 - Bold
  // Main header for top-level sections.
  // Associated color: text1
  // Default: 18px, Max: 27px
  final TextStyle header2;

  // Header 3 - Medium
  // Used as card headers.
  // Associated color: text1
  // Default: 16px, Max: 24px
  final TextStyle header3;

  // Sub-header 1 - Bold
  // Slightly larger sub-header, typically for tabs.
  // Associated color: text2
  // Default: 14px, Max: 21px
  final TextStyle subheader1;

  // Sub-header 2 - Medium
  // Standard sub-header, most common across the app.
  // Associated color: text2
  // Default: 13px, Max: 20px
  final TextStyle subheader2;

  // Sub-header 3 - Medium
  // Smallest sub-header, often paired with Header 1 for KPI descriptions.
  // Associated color: text3
  // Default: 12px, Max: 18px
  final TextStyle subheader3;

  // Text 1 - Regular
  // Main body text for longer copy (2+ lines).
  // Associated color: text2
  // Default: 12px, Max: 18px
  final TextStyle body1;

  // Text 2 - Regular
  // Secondary body text for supporting or smaller details.
  // Associated color: text3
  // Default: 10px, Max: 12px
  final TextStyle body2;

  // Nav Header - Medium
  // Used in the top/bottom navigation bar.
  // Associated color: text2
  // Default: 20px, Max: 20px
  final TextStyle navHeader;

  // Nav Text - Regular
  // Used in the bottom navigation bar.
  // Weight changes to Medium when selected.
  // Associated color: text2
  // Default: 10px, Max: 10px
  final TextStyle navBody;

  const FoundationsTextTheme({
    required this.title,
    required this.header1,
    required this.header2,
    required this.header3,
    required this.subheader1,
    required this.subheader2,
    required this.subheader3,
    required this.body1,
    required this.body2,
    required this.navHeader,
    required this.navBody,
  });

  factory FoundationsTextTheme.fromColors(FoundationsColorScheme colors) {
    return FoundationsTextTheme(
      title: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 32,
        color: colors.text1,
      ),
      header1: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 24,
        color: colors.text1,
      ),
      header2: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 18,
        color: colors.text1,
      ),
      header3: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 16,
        color: colors.text1,
      ),
      subheader1: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 14,
        color: colors.text2,
      ),
      subheader2: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 13,
        color: colors.text2,
      ),
      subheader3: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 12,
        color: colors.text2,
      ),
      body1: TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 12,
        color: colors.text2,
      ),
      body2: TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 10,
        color: colors.text3,
      ),
      navHeader: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 20,
        color: colors.text2,
      ),
      navBody: TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 10,
        color: colors.text2,
      ),
    );
  }

  TextTheme toTextTheme() {
    return TextTheme(
      displayLarge: title,
      headlineLarge: header1,
      headlineMedium: header2,
      headlineSmall: header3,
      titleLarge: subheader1,
      titleMedium: subheader2,
      titleSmall: subheader3,
      bodyLarge: body1,
      bodyMedium: body2,
      labelLarge: navHeader,
      labelSmall: navBody,
    );
  }

  @override
  FoundationsTextTheme copyWith({
    TextStyle? title,
    TextStyle? header1,
    TextStyle? header2,
    TextStyle? header3,
    TextStyle? subHeader1,
    TextStyle? subHeader2,
    TextStyle? subHeader3,
    TextStyle? text1,
    TextStyle? text2,
    TextStyle? navHeader,
    TextStyle? navText,
  }) {
    return FoundationsTextTheme(
      title: title ?? this.title,
      header1: header1 ?? this.header1,
      header2: header2 ?? this.header2,
      header3: header3 ?? this.header3,
      subheader1: subHeader1 ?? this.subheader1,
      subheader2: subHeader2 ?? this.subheader2,
      subheader3: subHeader3 ?? this.subheader3,
      body1: text1 ?? this.body1,
      body2: text2 ?? this.body2,
      navHeader: navHeader ?? this.navHeader,
      navBody: navText ?? this.navBody,
    );
  }

  @override
  FoundationsTextTheme lerp(
    ThemeExtension<FoundationsTextTheme>? other,
    double t,
  ) {
    if (other is! FoundationsTextTheme) return this;

    return FoundationsTextTheme(
      title: TextStyle.lerp(title, other.title, t)!,
      header1: TextStyle.lerp(header1, other.header1, t)!,
      header2: TextStyle.lerp(header2, other.header2, t)!,
      header3: TextStyle.lerp(header3, other.header3, t)!,
      subheader1: TextStyle.lerp(subheader1, other.subheader1, t)!,
      subheader2: TextStyle.lerp(subheader2, other.subheader2, t)!,
      subheader3: TextStyle.lerp(subheader3, other.subheader3, t)!,
      body1: TextStyle.lerp(body1, other.body1, t)!,
      body2: TextStyle.lerp(body2, other.body2, t)!,
      navHeader: TextStyle.lerp(navHeader, other.navHeader, t)!,
      navBody: TextStyle.lerp(navBody, other.navBody, t)!,
    );
  }
}
