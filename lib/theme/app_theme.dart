import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: AppColors.controlActivated,
      onPrimary: Colors.white,
      secondary: AppColors.controlActivated,
      onSecondary: Colors.white,
      surface: AppColors.surfaceWhite,
      onSurface: AppColors.surfaceBlack,
      error: Colors.red,
      onError: Colors.white,
    ),
    scaffoldBackgroundColor: AppColors.surfaceWhite,
    // Custom search view theme
    searchViewTheme: SearchViewThemeData(
      backgroundColor: Colors.transparent,
      hintStyle: AppTextStyles.searchHint,
      textStyle: AppTextStyles.searchTitle,
    ),
    // Checkbox theme matching Material animations
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
      checkColor: WidgetStateProperty.all(Colors.white),
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.controlActivated;
        if (states.contains(WidgetState.disabled)) return Colors.grey[400];
        return Colors.transparent;
      }),
      side: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return BorderSide.none;
        return BorderSide(color: AppColors.controlNormal, width: 2);
      }),
    ),
    // Radio theme
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.controlActivated;
        return AppColors.controlNormal;
      }),
    ),
    // Switch theme
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.controlActivated;
        return AppColors.switchThumbNormal;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.controlActivated.withOpacity(0.5);
        return AppColors.controlNormal.withOpacity(0.5);
      }),
    ),
    // Tooltip theme
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: AppColors.tooltipBackground,
        borderRadius: BorderRadius.circular(4),
      ),
      textStyle: AppTextStyles.tooltip,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6.5),
      verticalOffset: 16, // tooltip_y_offset_touch
      preferBelow: true,
      excludeFromSemantics: false,
    ),
    // Input decoration theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.transparent,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      hintStyle: AppTextStyles.searchHint,
    ),
    // App bar theme
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),
      iconTheme: IconThemeData(color: Colors.black),
    ),
    // List tile theme
    listTileTheme: ListTileThemeData(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      titleTextStyle: AppTextStyles.preferenceTitle,
      subtitleTextStyle: AppTextStyles.preferenceSubtitle,
      minLeadingWidth: 40,
    ),
    // Divider theme
    dividerTheme: DividerThemeData(
      color: Colors.grey[300],
      thickness: 1,
      space: 1,
    ),
  );

  static ThemeData darkTheme = lightTheme.copyWith(
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.controlActivated,
      onPrimary: Colors.black,
      secondary: AppColors.controlActivated,
      onSecondary: Colors.black,
      surface: AppColors.surfaceDark,
      onSurface: Colors.white,
      error: Colors.redAccent,
      onError: Colors.black,
    ),
    scaffoldBackgroundColor: AppColors.surfaceDark,
    tooltipTheme: lightTheme.tooltipTheme.copyWith(
      decoration: BoxDecoration(
        color: AppColors.tooltipBackground,
        borderRadius: BorderRadius.circular(4),
      ),
    ),
    appBarTheme: lightTheme.appBarTheme.copyWith(
      titleTextStyle: lightTheme.appBarTheme.titleTextStyle?.copyWith(color: Colors.white),
      iconTheme: lightTheme.appBarTheme.iconTheme?.copyWith(color: Colors.white),
    ),
    listTileTheme: lightTheme.listTileTheme.copyWith(
      titleTextStyle: AppTextStyles.preferenceTitle.copyWith(color: Colors.white),
      subtitleTextStyle: AppTextStyles.preferenceSubtitle.copyWith(color: Colors.white70),
    ),
    dividerTheme: lightTheme.dividerTheme.copyWith(
      color: Colors.grey[700],
    ),
    checkboxTheme: lightTheme.checkboxTheme.copyWith(
      side: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return BorderSide.none;
        return BorderSide(color: Colors.grey[400] ?? Colors.grey, width: 2);
      }),
    ),
  );
}