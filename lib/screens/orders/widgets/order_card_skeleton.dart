import 'package:flutter/material.dart';

import '../../../constants/index.dart';

Widget buildOrderCardSkeleton() {
  return Card(
    elevation: 0,
    color: AppColors.surfaceColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
    ),
    margin: const EdgeInsets.only(bottom: AppConstants.paddingSmall),
    child: Opacity(
      opacity: 0.3,
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          border: Border.all(
            color: AppColors.dividerColor,
            width: 2,
            style: BorderStyle.solid,
          ),
        ),
        child: const Center(
          child: Text(
            '📦 Dragging...',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ),
  );
}
