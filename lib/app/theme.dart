import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const _lightColorScheme = ColorScheme(
  primary: Color(0xFFA89FEB),
  onPrimary: Color(0xFFFFFFFF),
  secondary: Color(0xFF7B77D1),
  onSecondary: Color(0xFF3599CD),
  surface: Color(0xFFFFFFFF), //replace with custom gray
  onSurface: Color(0xFFFFFFFF),
  background: Color(0xFFdedee0),
  onBackground: Color(0xFFcfcfd1),
  error: Color(0xFFFF6060),
  onError: Color(0xFFFFFFFF),
  brightness: Brightness.light,
);

const _darkColorScheme = ColorScheme(
  primary: Color(0xFF6200EA),
  onPrimary: Color(0xFFFFFFFF),
  secondary: Color(0xFF3D5AFE),
  onSecondary: Color(0xFF3599CD),
  surface: Color(0xFF3b3129),
  onSurface: Color(0xFF514836),
  background: Color(0xFF000000),
  onBackground: Color(0xFFF5F5F5),
  error: Color(0xFFFF6060),
  onError: Color(0xFFFFFFFF),
  brightness: Brightness.dark,
);

class AppTheme {
  static TextTheme lightTextTheme = TextTheme(
    bodyLarge: GoogleFonts.openSans(
      fontSize: 16.0,
      fontWeight: FontWeight.w700,
      color: Colors.black54,
    ),
    bodyMedium: GoogleFonts.openSans(
      fontSize: 14.0,
      fontWeight: FontWeight.w600,
      color: Colors.black54,
    ),
    bodySmall: GoogleFonts.openSans(
      fontSize: 12.0,
      fontWeight: FontWeight.w300,
      color: Colors.black54,
    ),
    displayLarge: GoogleFonts.openSans(
      fontSize: 32.0,
      fontWeight: FontWeight.bold,
      color: _lightColorScheme.primary,
    ),
    displayMedium: GoogleFonts.openSans(
      fontSize: 21.0,
      fontWeight: FontWeight.w700,
      color: _lightColorScheme.primary,
    ),
    displaySmall: GoogleFonts.openSans(
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
      color: _lightColorScheme.primary,
    ),
    titleLarge: GoogleFonts.openSans(
      fontSize: 20.0,
      fontWeight: FontWeight.w600,
      color: _lightColorScheme.primary,
    ),
  );

  static TextTheme darkTextTheme = TextTheme(
    bodyLarge: GoogleFonts.openSans(
      fontSize: 16.0,
      fontWeight: FontWeight.w700,
      color: _darkColorScheme.onBackground,
    ),
    bodyMedium: GoogleFonts.openSans(
      fontSize: 14.0,
      fontWeight: FontWeight.w700,
      color: _darkColorScheme.onBackground,
    ),
    bodySmall: GoogleFonts.openSans(
      fontSize: 12.0,
      fontWeight: FontWeight.w700,
      color: _darkColorScheme.onBackground,
    ),
    displayLarge: GoogleFonts.openSans(
      fontSize: 32.0,
      fontWeight: FontWeight.bold,
      color: _darkColorScheme.primary,
    ),
    displayMedium: GoogleFonts.openSans(
      fontSize: 21.0,
      fontWeight: FontWeight.w700,
      color: _darkColorScheme.primary,
    ),
    displaySmall: GoogleFonts.openSans(
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
      color: _darkColorScheme.primary,
    ),
    titleLarge: GoogleFonts.openSans(
      fontSize: 20.0,
      fontWeight: FontWeight.w600,
      color: _darkColorScheme.primary,
    ),
  );

  static ThemeData light() {
    return ThemeData(
      brightness: Brightness.light,
      checkboxTheme: CheckboxThemeData(
        fillColor: MaterialStateColor.resolveWith((states) {
          return Colors.black;
        }),
      ),
      appBarTheme: const AppBarTheme(
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        foregroundColor: Colors.white,
        backgroundColor: Colors.black,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedItemColor: Colors.green,
      ),
      textTheme: lightTextTheme,
      colorScheme: _lightColorScheme,
      useMaterial3: true,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          elevation: MaterialStateProperty.all(0),
          backgroundColor:
              MaterialStateProperty.resolveWith(_getButtonBackgroundColor),
          foregroundColor:
              MaterialStateProperty.resolveWith(_getButtonForegroundColor),
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
          ),
          textStyle: MaterialStateProperty.all(
            GoogleFonts.openSans(
              fontSize: 18.0,
              fontWeight: FontWeight.w600,
              color: _darkColorScheme.primary,
            ),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          iconColor:
              MaterialStateProperty.resolveWith(_getButtonBackgroundColor),
        ),
      ),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      brightness: Brightness.dark,
      appBarTheme: AppBarTheme(
        foregroundColor: Colors.white,
        backgroundColor: Colors.grey[900],
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        foregroundColor: Colors.white,
        backgroundColor: Colors.green,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedItemColor: Colors.green,
      ),
      textTheme: darkTextTheme,
      colorScheme: _darkColorScheme,
      useMaterial3: true,
    );
  }
}

Color _getButtonBackgroundColor(Set<MaterialState> states) {
  const interactiveStates = <MaterialState>{
    MaterialState.disabled,
  };
  if (states.any(interactiveStates.contains)) {
    return _lightColorScheme.onBackground;
  }
  return _lightColorScheme.primary;
}

Color _getButtonForegroundColor(Set<MaterialState> states) {
  const interactiveStates = <MaterialState>{
    MaterialState.disabled,
  };
  if (states.any(interactiveStates.contains)) {
    return _lightColorScheme.onPrimary;
  }
  return _lightColorScheme.onPrimary;
}
