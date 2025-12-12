// ignore_for_file: deprecated_member_use

import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../models/pizza.dart';

class PizzaCard extends StatelessWidget {
  final Pizza pizza;
  final VoidCallback onTap;
  final VoidCallback onOrder;

  const PizzaCard({
    super.key,
    required this.pizza,
    required this.onTap,
    required this.onOrder,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            decoration: _cardDecoration(),
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                _pizzaImage(),
                const SizedBox(width: 14),
                _pizzaDetails(),
                _orderButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Card decoration
  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white.withOpacity(0.12),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: Colors.black.withOpacity(0.25), width: 1.5),
      boxShadow: [
        BoxShadow(
          color: Colors.white.withOpacity(0.10),
          blurRadius: 15,
          offset: const Offset(0, 6),
        ),
        BoxShadow(
          color: Colors.white.withOpacity(0.30),
          blurRadius: 10,
          offset: const Offset(-3, -3),
        ),
      ],
    );
  }

  // Pizza image
  Widget _pizzaImage() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.orange, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          'assets/images/${pizza.image}',
          width: 85,
          height: 85,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // Pizza info
  Widget _pizzaDetails() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            pizza.name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            pizza.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.black.withOpacity(0.85),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '\$${pizza.price.toStringAsFixed(2)}',
            style: const TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  // Order button
  Widget _orderButton() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: InkWell(
          onTap: onOrder,
          borderRadius: BorderRadius.circular(30),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.20),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: Colors.black.withOpacity(0.30),
                width: 1.3,
              ),
            ),
            child: const Text(
              "Place Order",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
