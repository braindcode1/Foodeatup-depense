import 'package:material_ui/material_ui.dart';

/// Charte FoodEatUp (maquette Figma cA2ALO1wSKGjnbPNhx0ysx, prototype plate-to-ledger).
class C {
  C._();
  static const primary = Color(0xFF007BFF);
  static const primarySoft = Color(0xFFE7F1FF);
  static const navy = Color(0xFF00346B);
  static const accent = Color(0xFFFFA500);
  static const accentSoft = Color(0xFFFFF3DC);
  static const background = Color(0xFFF4F7FB);
  static const ink = Color(0xFF0F1B2D);
  static const muted = Color(0xFF6B7A90);
  static const border = Color(0xFFE3E9F2);
  static const success = Color(0xFF15803D);
  static const successSoft = Color(0xFFE3F7EA);
  static const warning = Color(0xFFB26A00);
  static const warningSoft = Color(0xFFFFF3DC);
  static const danger = Color(0xFFD93036);
  static const dangerSoft = Color(0xFFFDE8E8);
  static const scanner = Color(0xFF111827);

  static const gradient = LinearGradient(colors: [primary, navy], begin: Alignment.topLeft, end: Alignment.bottomRight);
}

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: C.primary, primary: C.primary, surface: Colors.white, error: C.danger);
  const radius = BorderRadius.all(Radius.circular(14));
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    colorScheme: scheme,
    scaffoldBackgroundColor: C.background,
    textTheme: const TextTheme(
      headlineSmall: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: C.ink),
      titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: C.ink),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: C.ink),
      bodyMedium: TextStyle(fontSize: 14, color: C.ink),
      bodySmall: TextStyle(fontSize: 12, color: C.muted),
    ),
    appBarTheme: const AppBarTheme(backgroundColor: C.background, foregroundColor: C.ink, elevation: 0, scrolledUnderElevation: 0, centerTitle: false),
    cardTheme: const CardThemeData(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(18))),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: C.primary,
        minimumSize: const Size(48, 52),
        shape: const RoundedRectangleBorder(borderRadius: radius),
        textStyle: const TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: 15),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: C.primary,
        minimumSize: const Size(48, 52),
        side: const BorderSide(color: C.border),
        shape: const RoundedRectangleBorder(borderRadius: radius),
        textStyle: const TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: 15),
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: C.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: C.border),
      ),
    ),
    chipTheme: const ChipThemeData(
      side: BorderSide(color: C.border),
      shape: StadiumBorder(),
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: C.primarySoft,
      // « Fournisseurs » tient sur une ligne même sur un petit téléphone.
      labelTextStyle: WidgetStatePropertyAll(TextStyle(fontSize: 11, fontWeight: FontWeight.w500, overflow: TextOverflow.ellipsis)),
    ),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}
