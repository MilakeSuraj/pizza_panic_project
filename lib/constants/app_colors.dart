import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primaryOrange = Color(0xFFFF9800);
  static const Color primaryOrangeDark = Color(0xFFF57C00);
  static const Color primaryOrangeLight = Color(0xFFFFB74D);

  // Status Colors
  static const Color statusPlaced = Color(0xFFFF9800);
  static const Color statusPreparing = Color(0xFF2196F3);
  static const Color statusOutForDelivery = Color(0xFFE91E63);
  static const Color statusDelivered = Color(0xFF4CAF50);

  // Semantic Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF2196F3);

  // Neutral Colors
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color warmWhite = Color(0xFFFAF8F6);
  static const Color textPrimaryLight = Color(0xFF212121);
  static const Color textSecondaryLight = Color(0xFF757575);
  static const Color textHintLight = Color(0xFFBDBDBD);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFBDBDBD);
  static const Color textHintDark = Color(0xFF757575);

  // Background Colors
  static const Color backgroundColorLight = Color(0xFFFAF8F6);
  static const Color surfaceColorLight = Color(0xFFFAF8F6);
  static const Color backgroundColorDark = Color(0xFF121212);
  static const Color surfaceColorDark = Color(0xFF1E1E1E);
  static const Color dividerColorLight = Color(0xFFE0E0E0);
  static const Color dividerColorDark = Color(0xFF424242);

  // Card Colors
  static const Color cardBackgroundLight = Color(0xFFFFFFFF);
  static const Color cardBorderLight = Color(0xFFE0E0E0);
  static const Color cardBackgroundDark = Color(0xFF2C2C2C);
  static const Color cardBorderDark = Color(0xFF424242);

  // Get colors based on brightness
  static Color textPrimary(Brightness brightness) =>
      brightness == Brightness.light ? textPrimaryLight : textPrimaryDark;

  static Color textSecondary(Brightness brightness) =>
      brightness == Brightness.light ? textSecondaryLight : textSecondaryDark;

  static Color textHint(Brightness brightness) =>
      brightness == Brightness.light ? textHintLight : textHintDark;

  static Color backgroundColor(Brightness brightness) =>
      brightness == Brightness.light
          ? backgroundColorLight
          : backgroundColorDark;

  static Color surfaceColor(Brightness brightness) =>
      brightness == Brightness.light ? surfaceColorLight : surfaceColorDark;

  static Color dividerColor(Brightness brightness) =>
      brightness == Brightness.light ? dividerColorLight : dividerColorDark;

  static Color cardBackground(Brightness brightness) =>
      brightness == Brightness.light ? cardBackgroundLight : cardBackgroundDark;

  static Color cardBorder(Brightness brightness) =>
      brightness == Brightness.light ? cardBorderLight : cardBorderDark;

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryOrange, primaryOrangeDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Get color for order status
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'placed':
        return statusPlaced;
      case 'preparing':
        return statusPreparing;
      case 'outfordelivery':
        return statusOutForDelivery;
      case 'delivered':
        return statusDelivered;
      default:
        return statusPlaced;
    }
  }
}
