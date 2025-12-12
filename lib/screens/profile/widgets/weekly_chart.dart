import 'package:flutter/material.dart';

import '../../../constants/index.dart';

Widget buildWeeklyChart() {
  final weeklyData = [18, 28, 20, 18, 22, 25, 20];
  final maxValue = 30.0;

  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(7, (index) {
          final height = (weeklyData[index] / maxValue) * 80;
          return Column(
            children: [
              Container(
                width: 20,
                height: height,
                decoration: BoxDecoration(
                  color: index == 1
                      ? AppColors.primaryOrange
                      : AppColors.primaryOrange.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                ),
              ),
              const SizedBox(height: AppConstants.paddingSmall),
            ],
          );
        }),
      ),
      const SizedBox(height: AppConstants.paddingSmall),
      const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text('Mon',
              style: TextStyle(
                  fontSize: AppConstants.fontSmall,
                  color: AppColors.textSecondary)),
          Text('Tue',
              style: TextStyle(
                  fontSize: AppConstants.fontSmall,
                  color: AppColors.textSecondary)),
          Text('Wed',
              style: TextStyle(
                  fontSize: AppConstants.fontSmall,
                  color: AppColors.textSecondary)),
          Text('Thu',
              style: TextStyle(
                  fontSize: AppConstants.fontSmall,
                  color: AppColors.textSecondary)),
          Text('Fri',
              style: TextStyle(
                  fontSize: AppConstants.fontSmall,
                  color: AppColors.textSecondary)),
          Text('Sat',
              style: TextStyle(
                  fontSize: AppConstants.fontSmall,
                  color: AppColors.textSecondary)),
          Text('Sun',
              style: TextStyle(
                  fontSize: AppConstants.fontSmall,
                  color: AppColors.textSecondary)),
        ],
      ),
    ],
  );
}
