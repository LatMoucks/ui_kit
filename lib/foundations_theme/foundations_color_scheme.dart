import 'package:flutter/material.dart';

class FoundationsColorScheme extends ThemeExtension<FoundationsColorScheme> {
  const FoundationsColorScheme({
    required this.surface1,
    required this.surface2,
    required this.surface3,
    required this.surface4,
    required this.primary,
    required this.text1,
    required this.text2,
    required this.text3,
    required this.highlightedNav,
    required this.accent1,
    required this.accent2,
    required this.accent3,
    required this.accent4,
    required this.accent5,
    required this.accent6,
    required this.stroke1,
    required this.stroke2,
    required this.dropShadow1,
    required this.success,
    required this.error,
    required this.warning,
    required this.graph1,
    required this.graph2,
    required this.graph3,
    required this.graph4,
    required this.graph5,
    required this.graph6,
    required this.graph7,
    required this.graph8,
  });

  factory FoundationsColorScheme.dark() => const FoundationsColorScheme(
    surface1: _oil,
    surface2: _jet,
    surface3: _eerieBlack,
    surface4: _onyx,
    primary: _whiskerOrange,
    text1: _offWhite,
    text2: _antiFlashWhite,
    text3: _timberwolf,
    highlightedNav: _white,
    accent1: _blueSky,
    accent2: _tealSea,
    accent3: _blueBright,
    accent4: _pinkBright,
    accent5: _purpleSoft,
    accent6: _cyanBright,
    stroke1: _strokeDark1,
    stroke2: _strokeDark2,
    dropShadow1: _dropShadowDark,
    success: _greenSuccess,
    error: _redError,
    warning: _yellowWarning,
    graph1: _graphTeal,
    graph2: _graphViolet,
    graph3: _graphBlue,
    graph4: _graphPurple,
    graph5: _graphCyan,
    graph6: _graphPink,
    graph7: _graphSky,
    graph8: _graphMagenta,
  );

  ///^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  /// Why use hard-coded values here instead of pulling from
  /// WhiskerColors?
  ///
  /// These values are intentionally hard-coded to ensure the foundation
  /// layer remains a closed system. FoundationColors represents the
  /// *canonical source of truth* for all color tokens in the app.
  /// It should not depend on external constants, even those defined in
  /// WhiskerColors.
  ///
  /// Defining colors by name (e.g., `WhiskerColors.timerwolf`) is helpful
  /// for designers, but for developers it creates the temptation to use
  /// those named colors directly in widgets — effectively bypassing the
  /// design system and coupling implementation details to specific color
  /// values.
  ///
  /// If in the future we want to modify or create new themes,
  /// it will be trivial to simply define/modify a new factory method.
  ///....................................................................

  factory FoundationsColorScheme.light() => const FoundationsColorScheme(
    surface1: _antiFlashWhite,
    surface2: _offWhite,
    surface3: _white,
    surface4: _linen,
    primary: _whiskerOrange,
    text1: _jet,
    text2: _iron,
    text3: _silver,
    highlightedNav: _blackPearl,
    accent1: _blueSky,
    accent2: _tealSea,
    accent3: _blueDeep,
    accent4: _pinkFlare,
    accent5: _purpleRoyal,
    accent6: _aquaDark,
    stroke1: _antiFlashWhite,
    stroke2: _timberwolf,
    dropShadow1: _silver,
    success: _greenSuccess,
    error: _redError,
    warning: _yellowWarning,
    graph1: _graphTeal,
    graph2: _graphViolet,
    graph3: _graphBlue,
    graph4: _graphPurple,
    graph5: _graphCyan,
    graph6: _graphPink,
    graph7: _graphSky,
    graph8: _graphMagenta,
  );
  //^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  // The following comments are for the general use cases of each
  // token. It's possible for them to be used in different contexts.
  //....................................................................

  // Background
  final Color surface1;
  // Cards and modules
  final Color surface2;
  // Forms and outputs
  final Color surface3;
  // High surface level
  final Color surface4;
  final Color primary;
  // Headers
  final Color text1;
  // Sub-headers
  final Color text2;
  // Light text
  final Color text3;
  final Color highlightedNav;
  final Color accent1;
  final Color accent2;
  final Color accent3;
  final Color accent4;
  final Color accent5;
  final Color accent6;
  final Color stroke1;
  final Color stroke2;
  final Color dropShadow1;
  final Color success;
  final Color error;
  final Color warning;
  // NOTE: UI/UX eventually plans to consolidate these with the accent colors.
  // Widget-specific colors should not be reused elsewhere.
  final Color graph1;
  final Color graph2;
  final Color graph3;
  final Color graph4;
  final Color graph5;
  final Color graph6;
  final Color graph7;
  final Color graph8;

  // Light
  static const _white = Color(0xffffffff);
  static const _offWhite = Color(0xffFCFCFC);
  static const _antiFlashWhite = Color(0xffF1F1F1);
  static const _timberwolf = Color(0xffD3D3D3);
  static const _blackPearl = Color(0xff0f0f0f);
  static const _iron = Color(0xff5F5F5F);
  static const _silver = Color(0xffB4B4B4);
  static const _linen = Color(0xffFBFBF9);
  static const _onyx = Color(0xff444444);
  static const _whiskerOrange = Color(0xfffbb040);
  static const _blueSky = Color(0xff33a6f9);
  static const _tealSea = Color(0xff008290);
  static const _blueDeep = Color(0xff0474d0);
  static const _pinkFlare = Color(0xffd90673);
  static const _purpleRoyal = Color(0xff711fdf);
  static const _aquaDark = Color(0xff02808e);
  static const _greenSuccess = Color(0xff80cda7);
  static const _redError = Color(0xffe24e51);
  static const _yellowWarning = Color(0xffffd60b);

  // Graph (shared)
  static const _graphTeal = Color(0xff008290);
  static const _graphViolet = Color(0xffbf4cf8);
  static const _graphBlue = Color(0xff0867b4);
  static const _graphPurple = Color(0xff8c35ff);
  static const _graphCyan = Color(0xff33dbf9);
  static const _graphPink = Color(0xfffc59f7);
  static const _graphSky = Color(0xff33a6f9);
  static const _graphMagenta = Color(0xffcc1bc2);

  // Dark
  static const _oil = Color(0xff313131);
  static const _jet = Color(0xff3A3A3A);
  static const _eerieBlack = Color(0xff212121);
  static const _blueBright = Color(0xff1291f8);
  static const _pinkBright = Color(0xfff74fa6);
  static const _purpleSoft = Color(0xffaa77ec);
  static const _cyanBright = Color(0xff03adc0);
  static const _strokeDark1 = Color(0xff383838);
  static const _strokeDark2 = Color(0xff2D2D2D);
  static const _dropShadowDark = Color(0xff5B5B5B);

  /// Exports the FoundationsColorScheme into a Material [ColorScheme].
  ///
  /// This ensures integration with Material components that rely on
  /// [ColorScheme] while keeping Whisker’s foundations as the
  /// source of truth. The mapping is approximate, as Material's
  /// color model is less granular than Whisker’s design tokens.
  ColorScheme toMaterialColorScheme({bool isDark = false}) {
    return ColorScheme(
      brightness: isDark ? Brightness.dark : Brightness.light,
      primary: primary,
      onPrimary: text1,
      secondary: accent1,
      onSecondary: text1,
      surface: surface1,
      onSurface: text1,
      background: surface2,
      onBackground: text1,
      error: error,
      onError: surface1,
      tertiary: accent2,
      outline: stroke1,
      shadow: dropShadow1,
      surfaceTint: accent3,
      inversePrimary: accent4,
      secondaryContainer: accent5,
      onSecondaryContainer: accent6,
    );
  }

  @override
  FoundationsColorScheme copyWith({
    Color? white,
    Color? black,
    Color? whiskerOrange,
    Color? surface1,
    Color? surface2,
    Color? surface3,
    Color? surface4,
    Color? navigation,
    Color? primary,
    Color? text1,
    Color? text2,
    Color? text3,
    Color? highlightedNav,
    Color? accent1,
    Color? accent2,
    Color? accent3,
    Color? accent4,
    Color? accent5,
    Color? accent6,
    Color? stroke1,
    Color? stroke2,
    Color? dropShadow1,
    Color? success,
    Color? error,
    Color? warning,
    Color? graph1,
    Color? graph2,
    Color? graph3,
    Color? graph4,
    Color? graph5,
    Color? graph6,
    Color? graph7,
    Color? graph8,
    Color? graphLabel,
    Color? lcdBackground,
    Color? lcdInUse,
    Color? lcdOnboarding,
    Color? lcdSettings,
    Color? lcdError,
    Color? lcdWarning,
    Color? lcdIcons,
  }) {
    return FoundationsColorScheme(
      surface1: surface1 ?? this.surface1,
      surface2: surface2 ?? this.surface2,
      surface3: surface3 ?? this.surface3,
      surface4: surface4 ?? this.surface4,
      primary: primary ?? this.primary,
      text1: text1 ?? this.text1,
      text2: text2 ?? this.text2,
      text3: text3 ?? this.text3,
      highlightedNav: highlightedNav ?? this.highlightedNav,
      accent1: accent1 ?? this.accent1,
      accent2: accent2 ?? this.accent2,
      accent3: accent3 ?? this.accent3,
      accent4: accent4 ?? this.accent4,
      accent5: accent5 ?? this.accent5,
      accent6: accent6 ?? this.accent6,
      stroke1: stroke1 ?? this.stroke1,
      stroke2: stroke2 ?? this.stroke2,
      dropShadow1: dropShadow1 ?? this.dropShadow1,
      success: success ?? this.success,
      error: error ?? this.error,
      warning: warning ?? this.warning,
      graph1: graph1 ?? this.graph1,
      graph2: graph2 ?? this.graph2,
      graph3: graph3 ?? this.graph3,
      graph4: graph4 ?? this.graph4,
      graph5: graph5 ?? this.graph5,
      graph6: graph6 ?? this.graph6,
      graph7: graph7 ?? this.graph7,
      graph8: graph8 ?? this.graph8,
    );
  }

  @override
  FoundationsColorScheme lerp(
    ThemeExtension<FoundationsColorScheme>? other,
    double t,
  ) {
    if (other is! FoundationsColorScheme) return this;

    return FoundationsColorScheme(
      surface1: Color.lerp(surface1, other.surface1, t)!,
      surface2: Color.lerp(surface2, other.surface2, t)!,
      surface3: Color.lerp(surface3, other.surface3, t)!,
      surface4: Color.lerp(surface4, other.surface4, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      text1: Color.lerp(text1, other.text1, t)!,
      text2: Color.lerp(text2, other.text2, t)!,
      text3: Color.lerp(text3, other.text3, t)!,
      highlightedNav: Color.lerp(highlightedNav, other.highlightedNav, t)!,
      accent1: Color.lerp(accent1, other.accent1, t)!,
      accent2: Color.lerp(accent2, other.accent2, t)!,
      accent3: Color.lerp(accent3, other.accent3, t)!,
      accent4: Color.lerp(accent4, other.accent4, t)!,
      accent5: Color.lerp(accent5, other.accent5, t)!,
      accent6: Color.lerp(accent6, other.accent6, t)!,
      stroke1: Color.lerp(stroke1, other.stroke1, t)!,
      stroke2: Color.lerp(stroke2, other.stroke2, t)!,
      dropShadow1: Color.lerp(dropShadow1, other.dropShadow1, t)!,
      success: Color.lerp(success, other.success, t)!,
      error: Color.lerp(error, other.error, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      graph1: Color.lerp(graph1, other.graph1, t)!,
      graph2: Color.lerp(graph2, other.graph2, t)!,
      graph3: Color.lerp(graph3, other.graph3, t)!,
      graph4: Color.lerp(graph4, other.graph4, t)!,
      graph5: Color.lerp(graph5, other.graph5, t)!,
      graph6: Color.lerp(graph6, other.graph6, t)!,
      graph7: Color.lerp(graph7, other.graph7, t)!,
      graph8: Color.lerp(graph8, other.graph8, t)!,
    );
  }
}
