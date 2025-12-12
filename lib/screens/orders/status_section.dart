import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/index.dart';
import '../../models/order.dart';
import '../../providers/order_provider.dart';
import 'widgets/index.dart';

Widget buildStatusSection({
  required BuildContext context,
  required WidgetRef ref,
  required List<Order> allOrders,
  required String status,
  required List<String> statusTabs,
  required Function(Order order, Offset position) handleDragUpdate,
  required Function() handleDragEnd,
}) {
  final filteredOrders = allOrders
      .where((o) =>
          o.stage.name.toLowerCase() == status.toLowerCase() ||
          (status == 'Out for Delivery' && o.stage.name == 'outForDelivery'))
      .toList();

  return DragTarget<Order>(
    onAcceptWithDetails: (DragTargetDetails<Order> details) {
      final draggedOrder = details.data;
      final nextStageIndex = statusTabs.indexOf(status);

      if (nextStageIndex >= 0 && nextStageIndex < OrderStage.values.length) {
        ref
            .read(ordersProvider.notifier)
            .updateOrderStage(draggedOrder.id, nextStageIndex);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Order moved to $status',
              style: const TextStyle(
                  color: AppColors.white, fontWeight: FontWeight.bold),
            ),
            backgroundColor: AppColors.success,
            duration: const Duration(seconds: 2),
          ),
        );
        handleDragEnd();
      }
    },
    builder: (context, candidateData, rejectedData) {
      final isDraggedOver = candidateData.isNotEmpty;

      return RefreshIndicator(
        onRefresh: () async => ref.read(ordersProvider.notifier).refresh(),
        child: Container(
          decoration: BoxDecoration(
            border: isDraggedOver
                ? Border.all(
                    color: AppColors.primaryOrange,
                    width: 3,
                    style: BorderStyle.solid,
                  )
                : null,
            color: isDraggedOver
                ? AppColors.primaryOrange.withValues(alpha: 0.05)
                : null,
          ),
          child: filteredOrders.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.inbox,
                        size: 80,
                        color: AppColors.textSecondary.withValues(alpha: 0.2),
                      ),
                      const SizedBox(height: AppConstants.paddingMedium),
                      Text(
                        'No $status orders',
                        style: const TextStyle(
                          fontSize: AppConstants.fontBase,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (isDraggedOver)
                        Column(
                          children: const [
                            SizedBox(height: AppConstants.paddingMedium),
                            Text(
                              '⬇️ Drop order here',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.primaryOrange,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(AppConstants.paddingSmall),
                  itemCount: filteredOrders.length,
                  itemBuilder: (context, i) {
                    final order = filteredOrders[i];
                    final orderPrice = order.pizza.price * order.quantity;

                    return Draggable<Order>(
                      data: order,
                      feedback: buildDraggingCard(order, orderPrice),
                      onDragUpdate: (details) {
                        handleDragUpdate(order, details.globalPosition);
                      },
                      onDraggableCanceled: (_, __) {
                        handleDragEnd();
                      },
                      childWhenDragging: buildOrderCardSkeleton(),
                      child: buildOrderCard(
                        order,
                        orderPrice,
                        context,
                        ref,
                        statusTabs,
                      ),
                    );
                  },
                ),
        ),
      );
    },
  );
}
