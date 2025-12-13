// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../../../constants/index.dart';

Widget buildWeeklyChart(Brightness brightness) {
  final weeklyData = [18, 28, 20, 18, 22, 25, 20];
  const maxValue = 30.0;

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
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text('Mon',
              style: TextStyle(
                  fontSize: AppConstants.fontSmall,
                  color: AppColors.textSecondary(brightness))),
          Text('Tue',
              style: TextStyle(
                  fontSize: AppConstants.fontSmall,
                  color: AppColors.textSecondary(brightness))),
          Text('Wed',
              style: TextStyle(
                  fontSize: AppConstants.fontSmall,
                  color: AppColors.textSecondary(brightness))),
          Text('Thu',
              style: TextStyle(
                  fontSize: AppConstants.fontSmall,
                  color: AppColors.textSecondary(brightness))),
          Text('Fri',
              style: TextStyle(
                  fontSize: AppConstants.fontSmall,
                  color: AppColors.textSecondary(brightness))),
          Text('Sat',
              style: TextStyle(
                  fontSize: AppConstants.fontSmall,
                  color: AppColors.textSecondary(brightness))),
          Text('Sun',
              style: TextStyle(
                  fontSize: AppConstants.fontSmall,
                  color: AppColors.textSecondary(brightness))),
        ],
      ),
    ],
  );
}
