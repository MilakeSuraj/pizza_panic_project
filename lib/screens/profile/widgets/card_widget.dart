// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../../../constants/index.dart';

Widget cardWidget({
  required IconData icon,
  required Color iconColor,
  required String title,
  required String subtitle,
  required Brightness brightness,
}) {
  return Container(
    padding: const EdgeInsets.all(AppConstants.paddingMedium),
    decoration: BoxDecoration(
      color: AppColors.surfaceColor(brightness),
      borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      border: Border.all(color: AppColors.cardBorder(brightness)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(AppConstants.paddingSmall),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.2),
            borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
          ),
          child: Icon(icon, color: iconColor, size: AppConstants.iconMedium),
        ),
        const SizedBox(height: AppConstants.paddingMedium),
        Text(
          title,
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary(brightness)),
        ),
        const SizedBox(height: AppConstants.paddingSmall),
        Text(
          subtitle,
          style: TextStyle(
              fontSize: AppConstants.fontSmall,
              color: AppColors.textSecondary(brightness),
              fontWeight: FontWeight.w500),
        ),
      ],
    ),
  );
}
