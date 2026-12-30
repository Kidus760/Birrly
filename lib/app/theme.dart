import 'package:flutter/material.dart';

@immutable
class BirrlyColors extends ThemeExtension<BirrlyColors> {
  const BirrlyColors({
    required this.canvas,
    required this.surface,
    required this.inner,
    required this.hairline,
    required this.divider,
    required this.ink,
    required this.muted,
    required this.pine,
    required this.pineSoft,
    required this.ochre,
    required this.ochreSoft,
    required this.ochreBorder,
    required this.terracotta,
    required this.terracottaSoft,
    required this.btnPrimary,
    required this.onBtnPrimary,
    required this.navSurface,
    required this.navRim,
    required this.navActive,
    required this.navInactive,
  });

  final Color canvas, surface, inner, hairline, divider, ink, muted, pine, pineSoft, ochre, ochreSoft, ochreBorder;
  final Color terracotta, terracottaSoft, btnPrimary, onBtnPrimary, navSurface, navRim, navActive, navInactive;

  static const light = BirrlyColors(
    canvas: Color(0xFFF7F6F2),
    surface: Color(0xFFFFFFFF),
    inner: Color(0xFFF0EFEA),
    hairline: Color(0xFFE6E4DD),
    divider: Color(0xFFF0EFEA),
    ink: Color(0xFF18181B),
    muted: Color(0xFF71717A),
    pine: Color(0xFF1F6E58),
    pineSoft: Color(0xFFEBF5F1),
    ochre: Color(0xFFD99B26),
    ochreSoft: Color(0xFFFDF7E7),
    ochreBorder: Color(0xFFD99B26),
    terracotta: Color(0xFFC84B31),
    terracottaSoft: Color(0xFFFDECE8),
    btnPrimary: Color(0xFF18181B),
    onBtnPrimary: Color(0xFFFFFFFF),
    navSurface: Color(0xFF18181B),
    navRim: Color(0xFF18181B),
    navActive: Color(0xFFFFFFFF),
    navInactive: Color(0xFF9CA3AF),
  );

  static const dark = BirrlyColors(
    canvas: Color(0xFF0F1110),
    surface: Color(0xFF171A18),
    inner: Color(0xFF202422),
    hairline: Color(0xFF262B28),
    divider: Color(0xFF202422),
    ink: Color(0xFFF3F2EE),
    muted: Color(0xFF8E9590),
    pine: Color(0xFF4ADE95),
    pineSoft: Color(0xFF13261E),
    ochre: Color(0xFFEAB344),
    ochreSoft: Color(0xFF261F12),
    ochreBorder: Color(0xFF42341B),
    terracotta: Color(0xFFF07156),
    terracottaSoft: Color(0x24F07156), // 0x24 = 14% opacity
    btnPrimary: Color(0xFF2A856B),
    onBtnPrimary: Color(0xFFFFFFFF),
    navSurface: Color(0xFF1C201E),
    navRim: Color(0xFF2E3531),
    navActive: Color(0xFF4ADE95),
    navInactive: Color(0xFF8E9590),
  );

  @override
  BirrlyColors copyWith() => this;

  @override
  BirrlyColors lerp(ThemeExtension<BirrlyColors>? other, double t) =>
      t < 0.5 ? this : (other as BirrlyColors? ?? this);
}

TextTheme _buildTextTheme(BirrlyColors colors) {
  return TextTheme(
    headlineLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 28,
      fontWeight: FontWeight.w600,
      color: colors.ink,
      letterSpacing: -0.5,
    ),
    headlineMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 22,
      fontWeight: FontWeight.w600,
      color: colors.ink,
      letterSpacing: -0.3,
    ),
    titleLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: colors.ink,
    ),
    titleMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 15,
      fontWeight: FontWeight.w600,
      color: colors.ink,
    ),
    bodyLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 15,
      fontWeight: FontWeight.w400,
      color: colors.ink,
    ),
    bodyMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: colors.muted,
    ),
    labelLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: colors.onBtnPrimary,
    ),
    labelSmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 11,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.6,
      color: colors.muted,
    ),
  );
}

ThemeData buildBirrlyTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final colors = isDark ? BirrlyColors.dark : BirrlyColors.light;
  final colorScheme = ColorScheme(
    brightness: brightness,
    primary: colors.pine,
    onPrimary: Colors.white,
    primaryContainer: colors.pineSoft,
    onPrimaryContainer: colors.ink,
    secondary: colors.ochre,
    onSecondary: Colors.white,
    secondaryContainer: colors.ochreSoft,
    onSecondaryContainer: colors.ink,
    error: colors.terracotta,
    onError: Colors.white,
    errorContainer: colors.terracottaSoft,
    onErrorContainer: colors.terracotta,
    surface: colors.surface,
    onSurface: colors.ink,
    surfaceContainerHighest: colors.inner,
    outline: colors.hairline,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    fontFamily: 'Poppins',
    scaffoldBackgroundColor: colors.canvas,
    colorScheme: colorScheme,
    textTheme: _buildTextTheme(colors),
    cardTheme: CardThemeData(
      color: colors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colors.hairline, width: 0.8),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: colors.btnPrimary,
        foregroundColor: colors.onBtnPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        textStyle: const TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w600),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colors.ink,
        side: BorderSide(color: colors.hairline),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        textStyle: const TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w600),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colors.inner,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
    ),
    extensions: [colors],
  );
}
