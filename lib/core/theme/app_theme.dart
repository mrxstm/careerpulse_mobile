import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    fontFamily: 'Inter',

    // Global colors
    scaffoldBackgroundColor: AppColors.background,

    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.surface,
    ),

    // AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
      centerTitle: false,
    ),

    // Navigation Bar
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.background,
      indicatorColor: Colors.transparent,

      labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
        (states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: AppColors.selectedItem,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            );
          }

          return const TextStyle(
            color: AppColors.unselectedItem,
            fontWeight: FontWeight.w400,
            fontSize: 12,
          );
        },
      ),
    ),
  );
}