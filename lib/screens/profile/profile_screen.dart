import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/index.dart';
import '../../providers/auth_provider.dart';
import '../../providers/order_provider.dart';
import '../../providers/theme_provider.dart';
import 'widgets/index.dart';

class ProfileWidget extends ConsumerWidget {
  final String name;
  final String email;
  final VoidCallback onLogout;

  const ProfileWidget(
      {super.key,
      required this.name,
      required this.email,
      required this.onLogout});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allOrders = ref.watch(ordersProvider);
    final user = ref.watch(authProvider);
    final brightness = Theme.of(context).brightness;

    // Filter orders by user email
    final userOrders =
        allOrders.where((o) => o.userEmail == user?.email).toList();

    // Calculate stats
    final totalOrders = userOrders.length;
    final completedOrders =
        userOrders.where((o) => o.stage.name == 'delivered').length;
    final inProgressOrders =
        userOrders.where((o) => o.stage.name != 'delivered').length;
    final totalSpent = userOrders.fold<double>(
        0, (sum, order) => sum + (order.pizza.price * order.quantity));

    return Scaffold(
      backgroundColor: AppColors.backgroundColor(brightness),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header with settings menu
              Padding(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    PopupMenuButton(
                      onSelected: (value) {
                        if (value == 'logout') {
                          onLogout();
                        } else if (value == 'toggle_theme') {
                          ref.read(themeProvider.notifier).toggleTheme();
                        }
                      },
                      itemBuilder: (BuildContext context) => [
                        PopupMenuItem(
                          value: 'toggle_theme',
                          child: Row(
                            children: [
                              Icon(
                                Theme.of(context).brightness == Brightness.light
                                    ? Icons.dark_mode
                                    : Icons.light_mode,
                                color: AppColors.primaryOrange,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                AppStrings.toggleTheme,
                                style: TextStyle(
                                  color: Theme.of(context).brightness ==
                                          Brightness.light
                                      ? AppColors.textPrimaryLight
                                      : AppColors.textPrimaryDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'logout',
                          child: Row(
                            children: [
                              Icon(Icons.logout,
                                  color: AppColors.error, size: 18),
                              SizedBox(width: 8),
                              Text(AppStrings.logout,
                                  style: TextStyle(color: AppColors.error)),
                            ],
                          ),
                        ),
                      ],
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.surfaceColor(brightness),
                          borderRadius:
                              BorderRadius.circular(AppConstants.radiusMedium),
                        ),
                        padding:
                            const EdgeInsets.all(AppConstants.paddingSmall),
                        child: Icon(Icons.settings,
                            size: 20, color: AppColors.textPrimary(brightness)),
                      ),
                    ),
                  ],
                ),
              ),

              // Profile section
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.paddingMedium),
                child: Column(
                  children: [
                    // Profile picture
                    CircleAvatar(
                      radius: 45,
                      backgroundColor: AppColors.surfaceColor(brightness),
                      child: const Icon(Icons.person,
                          size: 50, color: AppColors.primaryOrange),
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    // Name and email
                    Text(
                      name,
                      style: TextStyle(
                          fontSize: AppConstants.fontXLarge,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary(brightness)),
                    ),
                    const SizedBox(height: AppConstants.paddingSmall),
                    Text(
                      email,
                      style: TextStyle(
                          fontSize: AppConstants.fontSmall,
                          color: AppColors.textSecondary(brightness),
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),
                  ],
                ),
              ),

              const SizedBox(height: AppConstants.paddingLarge),

              // Stats section
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.paddingMedium),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    statItem(
                        '$totalOrders', AppStrings.totalOrders, brightness),
                    statItem(
                        '$completedOrders', AppStrings.completed, brightness),
                    statItem(
                        '$inProgressOrders', AppStrings.inProgress, brightness),
                  ],
                ),
              ),

              const SizedBox(height: AppConstants.paddingLarge),

              // Cards grid
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.paddingMedium),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: cardWidget(
                            icon: Icons.star,
                            iconColor: AppColors.warning,
                            title: '4.5',
                            subtitle: AppStrings.userRating,
                            brightness: brightness,
                          ),
                        ),
                        const SizedBox(width: AppConstants.paddingSmall),
                        Expanded(
                          child: cardWidget(
                            icon: Icons.favorite,
                            iconColor: AppColors.error,
                            title: '12',
                            subtitle: AppStrings.favorites,
                            brightness: brightness,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.paddingSmall),
                    Row(
                      children: [
                        Expanded(
                          child: cardWidget(
                            icon: Icons.local_fire_department,
                            iconColor: AppColors.primaryOrange,
                            title: '\$${totalSpent.toStringAsFixed(2)}',
                            subtitle: AppStrings.totalSpent,
                            brightness: brightness,
                          ),
                        ),
                        const SizedBox(width: AppConstants.paddingSmall),
                        Expanded(
                          child: cardWidget(
                            icon: Icons.bolt,
                            iconColor: AppColors.warning,
                            title: '95',
                            subtitle: AppStrings.loyaltyPoints,
                            brightness: brightness,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppConstants.paddingLarge),

              // Weekly Orders section
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.paddingMedium),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.weeklyOrders,
                      style: TextStyle(
                          fontSize: AppConstants.fontBase,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary(brightness)),
                    ),
                    const SizedBox(height: AppConstants.paddingSmall),
                    Container(
                      padding: const EdgeInsets.all(AppConstants.paddingMedium),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceColor(brightness),
                        borderRadius:
                            BorderRadius.circular(AppConstants.radiusMedium),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.bolt,
                                  color: AppColors.primaryOrange, size: 16),
                              const SizedBox(width: AppConstants.paddingSmall),
                              Text(
                                '${userOrders.length} ${AppStrings.weeklyOrders}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: AppConstants.fontBase),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppConstants.paddingMedium),
                          buildWeeklyChart(brightness),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppConstants.paddingLarge),
            ],
          ),
        ),
      ),
    );
  }
}
