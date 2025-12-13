import 'package:flutter/material.dart';
import 'package:pizza_panic/constants/index.dart';
import 'package:pizza_panic/models/order.dart';

Widget buildDraggingCard(Order order, double orderPrice, BuildContext context) {
  return Material(
    elevation: 12,
    borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
    child: Container(
      width: 300,
      padding: const EdgeInsets.all(AppConstants.paddingSmall),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor(Theme.of(context).brightness),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        border: Border.all(
          color: AppColors.primaryOrange,
          width: 3,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryOrange.withValues(alpha: 0.4),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                child: Image.asset(
                  "assets/images/${order.pizza.image}",
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: AppConstants.paddingSmall),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.pizza.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '📍 ${order.address}',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary(
                            Theme.of(context).brightness),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '💰 \$${orderPrice.toStringAsFixed(2)}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              color: AppColors.success,
            ),
          ),
        ],
      ),
    ),
  );
}
