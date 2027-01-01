import 'package:material_ui/material_ui.dart';

class AppColors {
  AppColors._(); 

  // Brand
  static const Color primary = Color(0xFFD6BAFF); // main accent (buttons, links, selected items)
  static const Color secondary = Color(0xFF7B5EA7); // supporting accent (icon boxes, cards)
  static const Color onPrimary = Color(0xFF131315); // text / icons placed ON the primary color

  // Backgrounds
  static const Color background = Color(0xFF131315); // screen background
  static const Color surface = Color(0xFF1A1A1A); // cards, inputs, nav bar
  static const Color chipSurface = Color(0xFF222025); // small pills / chips
  static const Color border = Color(0xFF2E2E33); // thin outlines around cards

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF); // titles, important text
  static const Color textSecondary = Color(0xFFCCC4D1); // labels, supporting text
  static const Color textMuted = Color(0xFF9E9E9E); // hints, dates, descriptions

  // Navigation
  static const Color selectedItem = primary;
  static const Color unselectedItem = textSecondary;

  // Success and Error
  static const Color error = Color.fromARGB(255, 232, 100, 100);
  static const Color success = Color(0xFF6EE7A8);

  // Match badges (high / medium / low). Backgrounds are the text color at low opacity.
  static const Color matchHigh = Color(0xFF6EE7A8);
  static const Color matchMedium = Color(0xFFF7C56B);
  static const Color matchLow = Color(0xFFFF9A9A);

  // Input fields
  static const Color inputFill = surface;
  static const Color inputHint = textMuted;
}