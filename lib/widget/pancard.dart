import 'package:flutter/material.dart';

class PlanCard extends StatelessWidget {
  final Color color;
  final String title;
  final String price;
  final String subtitle;

  const PlanCard({
    super.key,
    required this.color,
    required this.title,
    required this.price,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 8),

            RichText(
              text: TextSpan(
                text: price,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                children: [
                  TextSpan(
                    text: " $subtitle",
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: color,
              ),
              onPressed: () {},
              child: const Text("Select Plan"),
            ),
          ],
        ),
      ),
    );
  }
}
