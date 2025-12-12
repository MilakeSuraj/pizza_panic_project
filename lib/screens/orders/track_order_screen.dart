import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/index.dart';
import '../../models/order.dart';

class TrackOrderScreen extends ConsumerWidget {
  final Order order;
  const TrackOrderScreen({super.key, required this.order});

  String formatOrderDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final orderDay = DateTime(date.year, date.month, date.day);
    final time = _formatTime(date);

    if (orderDay == today) return "Ordered Today • $time";
    if (orderDay == today.subtract(const Duration(days: 1))) {
      return "Ordered Yesterday • $time";
    }
    return "${_fullDate(date)} • $time";
  }

  String _formatTime(DateTime d) {
    int h = d.hour;
    final m = d.minute.toString().padLeft(2, '0');
    final ampm = h >= 12 ? "PM" : "AM";
    if (h == 0) h = 12;
    if (h > 12) h -= 12;
    return "$h:$m $ampm";
  }

  String _fullDate(DateTime d) {
    const months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec"
    ];
    return "${d.day} ${months[d.month - 1]} ${d.year}";
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final steps = ['Placed', 'Preparing', 'Out for Delivery', 'Delivered'];
    final idx = order.stage.index;
    final totalAmount = order.quantity * order.pizza.price;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primaryOrange,
        elevation: 0,
        title: const Text(AppStrings.trackOrder,
            style:
                TextStyle(color: AppColors.white, fontWeight: FontWeight.w600)),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back_ios, color: AppColors.white),
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 100,
            width: double.infinity,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: Image.asset(
                    "assets/images/${order.pizza.image}",
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned.fill(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                    child: Container(color: AppColors.black.withOpacity(0.28)),
                  ),
                ),
                Positioned(
                  left: 20,
                  bottom: -40,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius:
                          BorderRadius.circular(AppConstants.radiusMedium),
                      border: Border.all(
                        color: AppColors.white.withValues(alpha: 0.9),
                        width: 3,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(AppConstants.radiusSmall),
                      child: Image.asset(
                        "assets/images/${order.pizza.image}",
                        width: 75,
                        height: 75,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 55),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(15),
                    margin: const EdgeInsets.symmetric(horizontal: 25),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 225, 222, 222),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            offset: const Offset(0, 3))
                      ],
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(order.pizza.name,
                              style: const TextStyle(
                                  fontSize: 22, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          Text(
                            formatOrderDate(order.placedAt),
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryOrangeDark),
                          ),
                          const SizedBox(height: 16),
                          _info(AppStrings.quantity, "${order.quantity}"),
                          _info(AppStrings.address, order.address),
                          _info(AppStrings.status,
                              AppStrings.formatOrderStatus(order.stage.name)),
                          _info(AppStrings.orderid, order.id),
                          const SizedBox(height: 8),
                          Text(
                            "${AppStrings.totalAmount}: \$${totalAmount.toStringAsFixed(2)}",
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                                color: AppColors.success),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(AppStrings.orderProgress,
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryOrange)),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          children: List.generate(steps.length, (i) {
                            final done = i <= idx;

                            return Column(
                              children: [
                                CircleAvatar(
                                  radius: 10,
                                  backgroundColor: done
                                      ? AppColors.success
                                      : AppColors.textHint,
                                ),
                                if (i < steps.length - 1)
                                  if (i == idx)
                                    Column(
                                      children: [
                                        Container(
                                          width: 3,
                                          height: 25,
                                          color: AppColors.success,
                                        ),
                                        Container(
                                          width: 3,
                                          height: 25,
                                          color: AppColors.dividerColor,
                                        ),
                                      ],
                                    )
                                  else
                                    Container(
                                      width: 3,
                                      height: 50,
                                      color: done
                                          ? AppColors.success
                                          : AppColors.dividerColor,
                                    ),
                              ],
                            );
                          }),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: List.generate(steps.length, (i) {
                              final done = i <= idx;

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 49),
                                child: Text(
                                  steps[i],
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: done
                                        ? AppColors.textPrimary
                                        : AppColors.textSecondary,
                                    fontWeight: done
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _info(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppConstants.paddingSmall),
      child: RichText(
        text: TextSpan(
          text: "$title: ",
          style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontSize: AppConstants.fontBase),
          children: [
            TextSpan(
              text: value,
              style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.normal,
                  fontSize: AppConstants.fontBase),
            ),
          ],
        ),
      ),
    );
  }
}
