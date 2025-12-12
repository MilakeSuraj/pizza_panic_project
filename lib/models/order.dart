import 'pizza.dart';

enum OrderStage { placed, preparing, outForDelivery, delivered }

class Order {
  final String id;
  final Pizza pizza;
  final String customerName;
  final String address;
  int quantity;
  OrderStage stage;
  final DateTime placedAt;
  final String userEmail;

  Order({
    required this.id,
    required this.pizza,
    required this.customerName,
    required this.address,
    this.quantity = 1,
    this.stage = OrderStage.placed,
    DateTime? placedAt,
    this.userEmail = '',
  }) : placedAt = placedAt ?? DateTime.now();

  factory Order.fromJson(Map<String, dynamic> j) {
    return Order(
      id: j['id'],
      pizza: Pizza.fromJson(j['pizza']),
      customerName: j['customerName'],
      address: j['address'],
      quantity: j['quantity'] ?? 1,
      stage: OrderStage.values[j['stage']],
      placedAt: DateTime.parse(j['placedAt']),
      userEmail: j['userEmail'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'pizza': pizza.toJson(),
        'customerName': customerName,
        'address': address,
        'quantity': quantity,
        'stage': stage.index,
        'placedAt': placedAt.toIso8601String(),
        'userEmail': userEmail,
      };
}
