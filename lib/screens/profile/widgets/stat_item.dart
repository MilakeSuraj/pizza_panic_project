import 'package:flutter/material.dart';

import '../../../constants/index.dart';

Widget statItem(String value, String label) {
  return Column(
    children: [
      Text(
        value,
        style: const TextStyle(
            fontSize: AppConstants.fontXLarge,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary),
      ),
      const SizedBox(height: AppConstants.paddingSmall),
      Text(
        label,
        style: const TextStyle(
            fontSize: AppConstants.fontSmall,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500),
      ),
    ],
  );
}
