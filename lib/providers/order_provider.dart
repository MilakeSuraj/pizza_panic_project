import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../models/order.dart';
import '../models/pizza.dart';

final pizzasProvider = FutureProvider<List<Pizza>>((ref) async {
  final data = await rootBundle.loadString('assets/pizzas.json');
  final list =
      (json.decode(data) as List).map((e) => Pizza.fromJson(e)).toList();
  return list;
});

final ordersProvider =
    StateNotifierProvider<OrdersNotifier, List<Order>>((ref) {
  return OrdersNotifier();
});

class OrdersNotifier extends StateNotifier<List<Order>> {
  OrdersNotifier() : super([]) {
    loadFromLocal();
  }

  // Get orders file path
  Future<File> _localFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/orders.json');
  }

  // Load orders from local file
  Future<void> loadFromLocal() async {
    try {
      final f = await _localFile();
      if (await f.exists()) {
        final s = await f.readAsString();
        final list =
            (json.decode(s) as List).map((e) => Order.fromJson(e)).toList();
        state = list;
      } else {
        state = [];
      }
    } catch (e) {
      state = [];
    }
  }

  // Refresh orders from file
  Future<void> refresh() async {
    await loadFromLocal();
  }

  // Save orders to file
  Future<void> _save() async {
    final f = await _localFile();
    await f.writeAsString(json.encode(state.map((o) => o.toJson()).toList()));
  }

  // Add new order
  Future<void> addOrder(Order order) async {
    state = [...state, order];
    await _save();
  }

  // Advance order to next stage
  Future<void> advanceStage(String orderId) async {
    state = state.map((o) {
      if (o.id == orderId && o.stage.index < OrderStage.delivered.index) {
        o.stage = OrderStage.values[o.stage.index + 1];
      }
      return o;
    }).toList();
    await _save();
  }

  // Update order to specific stage
  Future<void> updateOrderStage(String orderId, int stageIndex) async {
    state = state.map((o) {
      if (o.id == orderId &&
          stageIndex >= 0 &&
          stageIndex < OrderStage.values.length) {
        o.stage = OrderStage.values[stageIndex];
      }
      return o;
    }).toList();
    await _save();
  }

  // Assign orders to user
  Future<void> assignOrdersToUser(String userEmail) async {
    state = state.map((o) {
      if (o.userEmail.isEmpty) {
        return Order(
          id: o.id,
          pizza: o.pizza,
          customerName: o.customerName,
          address: o.address,
          quantity: o.quantity,
          userEmail: userEmail,
          placedAt: o.placedAt,
          stage: o.stage,
        );
      }
      return o;
    }).toList();
    await _save();
  }

  // Clear all orders
  Future<void> clearOrders() async {
    state = [];
    final f = await _localFile();
    if (await f.exists()) {
      await f.delete();
    }
  }

  // Remove order by ID
  void removeOrder(String orderId) {
    state = state.where((o) => o.id != orderId).toList();
    _save();
  }
}
