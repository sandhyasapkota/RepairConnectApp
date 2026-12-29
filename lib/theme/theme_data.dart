import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const Color background = Color(0xFFF5F7FB);
  static const Color navy = Color(0xFF102542);
  static const Color primary = Color(0xFF246BFD);
  static const Color secondaryText = Color(0xFF65758B);
  static const Color mutedText = Color(0xFF718096);
  static const Color selectedSurface = Color(0xFFEDF4FF);
  static const Color surface = Colors.white;
  static const Color border = Color(0xFFE4EAF2);
  static const Color fieldText = Color(0xFF142B49);
  static const Color progressTrack = Color(0xFFAAB9CD);
  static const Color quoteSurface = Color(0xFFE8F1FF);
  static const Color quoteAccent = Color(0xFF2457AC);
  static const Color quoteBorder = Color(0xFFD8E4F5);
  static const Color quoteShadow = Color(0x05102542);
  static const Color quoteAvatar = Color(0xFFE3F8FC);
  static const Color splashBackground = Color(0xFF0C2647);
  static const Color splashBlue = Color(0xFF2979FF);
  static const Color splashText = Color(0xFFD0DDF0);
  static const Color splashMutedText = Color(0xFF768292);
  static const Color splashRing = Color(0xFF102E54);
  static const Color splashRingBorder = Color(0xFF23436B);
  static const Color splashInnerRing = Color(0xFF12335C);
  static const Color splashInnerRingBorder = Color(0xFF284C78);
  static const Color splashIconSurface = Color(0xFF2B415C);
  static const Color splashIconBorder = Color(0xFF3E5878);
  static const Color splashIcon = Color(0xFFB8C7D9);
  static const Color success = Color(0xFF1B8A5A);
}

abstract final class AppTheme {
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    colorScheme:
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.primary,
          onPrimary: AppColors.surface,
          secondary: AppColors.navy,
          surface: AppColors.surface,
        ),
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.surface,
      foregroundColor: AppColors.navy,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      titleTextStyle: TextStyle(
        color: AppColors.navy,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    ),
    textTheme: ThemeData.light().textTheme.apply(
      bodyColor: AppColors.navy,
      displayColor: AppColors.navy,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.surface,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.primary,
        side: const BorderSide(color: AppColors.border),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      contentPadding: EdgeInsets.all(12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        borderSide: BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        borderSide: BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        borderSide: BorderSide(color: AppColors.primary),
      ),
    ),
  );
}
