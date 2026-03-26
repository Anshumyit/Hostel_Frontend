import 'package:flutter/material.dart';

Widget roomCard({
  required String title,
  required String subtitle,
  required String image,
}) {
  return Expanded(
    child: Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              image,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold)),
                Text(subtitle,
                    style:
                    const TextStyle(color: Colors.grey)),
                const SizedBox(height: 6),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text("View Details"),
                )
              ],
            ),
          )
        ],
      ),
    ),
  );
}