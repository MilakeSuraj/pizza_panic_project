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
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);

  // Background Colors
  static const Color backgroundColor = Color(0xFFFAF8F6);
  static const Color surfaceColor = Color(0xFFFAF8F6);
  static const Color dividerColor = Color(0xFFE0E0E0);

  // Card Colors
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color cardBorder = Color(0xFFE0E0E0);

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
