import 'package:flutter/material.dart';

import '../../../constants/index.dart';

Widget statItem(String value, String label, Brightness brightness) {
  return Column(
    children: [
      Text(
        value,
        style: TextStyle(
            fontSize: AppConstants.fontXLarge,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary(brightness)),
      ),
      const SizedBox(height: AppConstants.paddingSmall),
      Text(
        label,
        style: TextStyle(
            fontSize: AppConstants.fontSmall,
            color: AppColors.textSecondary(brightness),
            fontWeight: FontWeight.w500),
      ),
    ],
  );
}
