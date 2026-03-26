

import 'dart:ui';
import 'package:flutter/material.dart';


Widget actionButton({
  required Color color,
  required IconData icon,
  required String title,
  required String subtitle,
}) {
  return Expanded(
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 30),
          const SizedBox(height: 6),
          Text(title,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
          Text(subtitle,
              style:
              const TextStyle(color: Colors.white70)),
        ],
      ),
    ),
  );
}