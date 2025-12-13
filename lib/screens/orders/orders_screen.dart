// ignore_for_file: deprecated_member_use

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/index.dart';
import '../../models/order.dart';
import '../../providers/auth_provider.dart';
import '../../providers/order_provider.dart';
import 'status_section.dart';

// ============================================================================
// IMPROVED ORDER MANAGEMENT WITH DRAG-TO-SWIPE TABS
// ============================================================================
class OrdersListWidget extends ConsumerStatefulWidget {
  const OrdersListWidget({super.key});

  @override
  ConsumerState<OrdersListWidget> createState() => _OrdersListWidgetState();
}

class _OrdersListWidgetState extends ConsumerState<OrdersListWidget>
    with SingleTickerProviderStateMixin {
  // Status tabs in order
  static const List<String> statusTabs = [
    'Placed',
    'Preparing',
    'Out for Delivery',
    'Delivered'
  ];

  late TabController _tabController;
  Order? _draggedOrder;
  Timer? _autoSwipeTimer;

  @override
  void initState() {
    super.initState();
    _tabController =
        TabController(length: statusTabs.length, vsync: this, initialIndex: 0);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _autoSwipeTimer?.cancel();
    super.dispose();
  }

  // Auto-switch to next tab when dragging towards right
  void _handleDragUpdate(Order order, Offset position) {
    _draggedOrder = order;

    // Get screen width
    final screenWidth = MediaQuery.of(context).size.width;

    // Responsive thresholds for instant switching
    final rightThreshold = screenWidth * 0.75; // Trigger at 75% right
    final leftThreshold = screenWidth * 0.25; // Trigger at 25% left

    // Detect if currently dragging towards right
    final isDraggingRight = position.dx > rightThreshold;
    final isDraggingLeft = position.dx < leftThreshold;

    if (isDraggingRight && _tabController.index < statusTabs.length - 1) {
      // Dragging towards right - switch to next tab instantly
      _autoSwipeTimer?.cancel();
      _autoSwipeTimer = Timer(const Duration(milliseconds: 50), () {
        if (mounted && _draggedOrder != null) {
          _tabController.animateTo(
            _tabController.index + 1,
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
          );
        }
      });
    } else if (isDraggingLeft && _tabController.index > 0) {
      // Dragging towards left - switch to previous tab instantly
      _autoSwipeTimer?.cancel();
      _autoSwipeTimer = Timer(const Duration(milliseconds: 50), () {
        if (mounted && _draggedOrder != null) {
          _tabController.animateTo(
            _tabController.index - 1,
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
          );
        }
      });
    } else {
      // User moved back towards center, cancel pending tab switch
      _autoSwipeTimer?.cancel();
      _autoSwipeTimer = null;
    }
  }

  void _handleDragEnd() {
    _autoSwipeTimer?.cancel();
    _draggedOrder = null;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, _) {
        final brightness = Theme.of(context).brightness;
        final user = ref.watch(authProvider);
        final allOrders = ref.watch(ordersProvider);

        // Get all orders for this user
        var orders = allOrders.where((o) => o.userEmail == user?.email).toList()
          ..sort((a, b) => b.placedAt.compareTo(a.placedAt));

        // Calculate order counts for each status
        final Map<String, int> statusCounts = {};
        for (var status in statusTabs) {
          statusCounts[status] = orders
              .where((o) =>
                  o.stage.name.toLowerCase() == status.toLowerCase() ||
                  (status == 'Out for Delivery' &&
                      o.stage.name == 'outForDelivery'))
              .length;
        }

        return Column(
          children: [
            // Tab bar with count badges
            Container(
              color: AppColors.backgroundColor(brightness),
              child: TabBar(
                controller: _tabController,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                labelColor: AppColors.primaryOrange,
                unselectedLabelColor: AppColors.textSecondary(brightness),
                indicatorColor: AppColors.primaryOrange,
                indicatorWeight: 3,
                tabs: statusTabs.map((status) {
                  final count = statusCounts[status] ?? 0;
                  return Tab(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            status,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 1),
                            decoration: BoxDecoration(
                              color: AppColors.primaryOrange,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '$count',
                              style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            // TabBarView for status sections
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: statusTabs
                    .map((status) => buildStatusSection(
                          context: context,
                          ref: ref,
                          allOrders: orders,
                          status: status,
                          statusTabs: statusTabs,
                          handleDragUpdate: _handleDragUpdate,
                          handleDragEnd: _handleDragEnd,
                        ))
                    .toList(),
              ),
            ),
          ],
        );
      },
    );
  }
}
