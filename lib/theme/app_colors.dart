import 'package:flutter/material.dart';

class AppColors {
  // Brand
  static const Color primary = Color(
    0xFF5367FF,
  ); // Primary blue used in buttons and selected states
  static const Color primaryLight = Color(
    0xFF7A89FF,
  ); // Lighter blue for unselected chips or gradients
  static const Color primaryExtraLight = Color(
    0xFFAAB5FF,
  ); // Very light blue for disabled/unselected states

  // Backgrounds
  static const Color background = Color(
    0xFFF1F3F8,
  ); // General screen background (light grayish-blue)
  static const Color cardBackground =
      Colors.white; // White for text fields and elevated cards
  static const Color promoCardStart = Color(
    0xFF5367FF,
  ); // Start of gradient in promo card
  static const Color promoCardEnd = Color(
    0xFF6B7BFF,
  ); // End of gradient in promo card

  // Text
  static const Color textPrimary = Color(
    0xFF272A3F,
  ); // Dark grey/navy for titles and main text
  static const Color textSecondary = Color(
    0xFF888B9E,
  ); // Light grey for labels, hints, and secondary text
  static const Color textLight =
      Colors.white; // White text for buttons and promo cards

  // States & Borders
  static const Color border = Color(
    0xFFE2E4EC,
  ); // Very light grey for input borders
  static const Color divider = Color(0xFFEAECF4);

  // Card Brands (Example colors)
  static const Color mastercardRed = Color(0xFFEB001B);
  static const Color mastercardYellow = Color(0xFFF79E1B);
}
