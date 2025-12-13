import 'dart:async';

import 'package:animated_confirm_dialog/animated_confirm_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pizza_panic/models/order.dart';
import 'package:pizza_panic/providers/order_provider.dart';

import '../../../constants/index.dart';
import '../track_order_screen.dart';

Widget buildOrderCard(
  Order order,
  double orderPrice,
  BuildContext context,
  WidgetRef ref,
  List<String> statusTabs,
) {
  return Dismissible(
    key: Key(order.id),
    direction: DismissDirection.horizontal,
    background: Container(
      color: AppColors.error,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.only(left: AppConstants.paddingMedium),
      child: const Icon(Icons.delete, color: AppColors.white),
    ),
    secondaryBackground: Container(
      color: AppColors.error,
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: AppConstants.paddingMedium),
      child: const Icon(Icons.delete, color: AppColors.white),
    ),
    confirmDismiss: (_) async {
      final completer = Completer<bool>();
      showCustomDialog(
        context: context,
        title: AppStrings.deleteOrder,
        message: AppStrings.deleteConfirmation,
        cancelButtonText: AppStrings.no,
        confirmButtonTextColor: AppColors.white,
        confirmButtonText: AppStrings.yes,
        cancelButtonColor: AppColors.error,
        confirmButtonColor: AppColors.success,
        onCancel: () {
          Navigator.pop(context);
          completer.complete(false);
        },
        onConfirm: () {
          Navigator.pop(context);
          completer.complete(true);
        },
        isFlip: true,
      );
      return completer.future;
    },
    onDismissed: (_) => ref.read(ordersProvider.notifier).removeOrder(order.id),
    child: InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TrackOrderScreen(order: order),
          ),
        );
      },
      child: Card(
        elevation: 3,
        color: AppColors.surfaceColor(Theme.of(context).brightness),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        ),
        margin: const EdgeInsets.only(bottom: AppConstants.paddingSmall),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingSmall),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🍕 LEFT IMAGE
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                  border: Border.all(color: Colors.orange, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                  child: Image.asset(
                    "assets/images/${order.pizza.image}",
                    width: 55,
                    height: 55,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: AppConstants.paddingMedium),
              // 📌 RIGHT SIDE CONTENT
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔶 TOP ROW
                    SizedBox(
                      height: 30,
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              order.pizza.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: AppConstants.fontBase,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          // 🔽 STATUS DROPDOWN
                          DropdownButton<int>(
                            value: order.stage.index,
                            icon: const Icon(Icons.arrow_drop_down,
                                color: AppColors.primaryOrange),
                            underline: Container(),
                            onChanged: (int? newIndex) {
                              if (newIndex != null) {
                                ref
                                    .read(ordersProvider.notifier)
                                    .updateOrderStage(order.id, newIndex);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      '✅ Order moved to ${statusTabs[newIndex]}',
                                      style: const TextStyle(
                                          color: AppColors.white,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    backgroundColor: AppColors.success,
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                              }
                            },
                            items: List.generate(
                              statusTabs.length,
                              (index) => DropdownMenuItem<int>(
                                value: index,
                                child: Row(
                                  children: [
                                    Container(
                                      width: 10,
                                      height: 10,
                                      decoration: BoxDecoration(
                                        color: AppColors.getStatusColor(
                                            OrderStage.values[index].name),
                                        borderRadius: BorderRadius.circular(2),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      statusTabs[index],
                                      style: const TextStyle(
                                        fontSize: AppConstants.fontSmall,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.location_on,
                            size: 14, color: AppColors.primaryOrange),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            order.address,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: AppConstants.fontLarge,
                                color: AppColors.textSecondary(
                                    Theme.of(context).brightness)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: Text(
                            "\$${orderPrice.toStringAsFixed(2)}",
                            style: const TextStyle(
                              fontSize: AppConstants.fontLarge,
                              fontWeight: FontWeight.bold,
                              color: AppColors.success,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
