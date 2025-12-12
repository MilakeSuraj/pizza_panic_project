import 'package:flutter/material.dart';

import '../../../constants/index.dart';

Widget cardWidget({
  required IconData icon,
  required Color iconColor,
  required String title,
  required String subtitle,
}) {
  return Container(
    padding: const EdgeInsets.all(AppConstants.paddingMedium),
    decoration: BoxDecoration(
      color: AppColors.backgroundColor,
      borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      border: Border.all(color: AppColors.cardBorder),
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
          style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary),
        ),
        const SizedBox(height: AppConstants.paddingSmall),
        Text(
          subtitle,
          style: const TextStyle(
              fontSize: AppConstants.fontSmall,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500),
        ),
      ],
    ),
  );
}
