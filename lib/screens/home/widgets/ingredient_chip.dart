// ignore_for_file: deprecated_member_use, duplicate_ignore

import 'package:flutter/material.dart';

Widget ingredientChip(String title, String imageName) {
  return Column(
    children: [
      Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.orange[50],
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: Colors.orange, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(255, 16, 16, 16).withOpacity(0.3),
              blurRadius: 6,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            'assets/images/$imageName.png',
            fit: BoxFit.cover,
          ),
        ),
      ),
      const SizedBox(height: 6),
      Text(title, style: const TextStyle(fontSize: 12)),
    ],
  );
}
